import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AddDisplayKnowledgeRequest : Tea.TeaModel {
    public class Records : Tea.TeaModel {
        public var imageUrl: String?

        public var skuId: String?

        public var skuName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.skuId != nil {
                map["SkuId"] = self.skuId!
            }
            if self.skuName != nil {
                map["SkuName"] = self.skuName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["SkuId"] as? String {
                self.skuId = value
            }
            if let value = dict["SkuName"] as? String {
                self.skuName = value
            }
        }
    }
    public var ragId: String?

    public var records: [AddDisplayKnowledgeRequest.Records]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.records != nil {
            var tmp : [Any] = []
            for k in self.records! {
                tmp.append(k.toMap())
            }
            map["Records"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["Records"] as? [Any?] {
            var tmp : [AddDisplayKnowledgeRequest.Records] = []
            for v in value {
                if v != nil {
                    var model = AddDisplayKnowledgeRequest.Records()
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

public class AddDisplayKnowledgeShrinkRequest : Tea.TeaModel {
    public var ragId: String?

    public var recordsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.recordsShrink != nil {
            map["Records"] = self.recordsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["Records"] as? String {
            self.recordsShrink = value
        }
    }
}

public class AddDisplayKnowledgeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Results : Tea.TeaModel {
            public var errorCode: String?

            public var errorMessage: String?

            public var index: Int32?

            public var recordId: Int64?

            public var skuId: String?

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
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["ErrorMessage"] = self.errorMessage!
                }
                if self.index != nil {
                    map["Index"] = self.index!
                }
                if self.recordId != nil {
                    map["RecordId"] = self.recordId!
                }
                if self.skuId != nil {
                    map["SkuId"] = self.skuId!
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
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["Index"] as? Int32 {
                    self.index = value
                }
                if let value = dict["RecordId"] as? Int64 {
                    self.recordId = value
                }
                if let value = dict["SkuId"] as? String {
                    self.skuId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["Success"] as? Bool {
                    self.success = value
                }
            }
        }
        public var acceptedCount: Int32?

        public var errorCode: String?

        public var errorMessage: String?

        public var failedCount: Int32?

        public var knowledgeBaseStatus: String?

        public var ragId: String?

        public var results: [AddDisplayKnowledgeResponseBody.Data.Results]?

        public var success: Bool?

        public var taskId: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.acceptedCount != nil {
                map["AcceptedCount"] = self.acceptedCount!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.failedCount != nil {
                map["FailedCount"] = self.failedCount!
            }
            if self.knowledgeBaseStatus != nil {
                map["KnowledgeBaseStatus"] = self.knowledgeBaseStatus!
            }
            if self.ragId != nil {
                map["RagId"] = self.ragId!
            }
            if self.results != nil {
                var tmp : [Any] = []
                for k in self.results! {
                    tmp.append(k.toMap())
                }
                map["Results"] = tmp
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AcceptedCount"] as? Int32 {
                self.acceptedCount = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["FailedCount"] as? Int32 {
                self.failedCount = value
            }
            if let value = dict["KnowledgeBaseStatus"] as? String {
                self.knowledgeBaseStatus = value
            }
            if let value = dict["RagId"] as? String {
                self.ragId = value
            }
            if let value = dict["Results"] as? [Any?] {
                var tmp : [AddDisplayKnowledgeResponseBody.Data.Results] = []
                for v in value {
                    if v != nil {
                        var model = AddDisplayKnowledgeResponseBody.Data.Results()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.results = tmp
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: AddDisplayKnowledgeResponseBody.Data?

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
            var model = AddDisplayKnowledgeResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class AddDisplayKnowledgeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddDisplayKnowledgeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AddDisplayKnowledgeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class AiTryOnRequest : Tea.TeaModel {
    public var clothImageUrl: String?

    public var clothType: String?

    public var mode: String?

    public var modelImageUrl: String?

    public var modelTemplateUrl: String?

    public var poseTemplateUrl: String?

    public var quality: String?

    public var ratio: String?

    public var resolution: String?

    public var tryonType: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clothImageUrl != nil {
            map["ClothImageUrl"] = self.clothImageUrl!
        }
        if self.clothType != nil {
            map["ClothType"] = self.clothType!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.modelImageUrl != nil {
            map["ModelImageUrl"] = self.modelImageUrl!
        }
        if self.modelTemplateUrl != nil {
            map["ModelTemplateUrl"] = self.modelTemplateUrl!
        }
        if self.poseTemplateUrl != nil {
            map["PoseTemplateUrl"] = self.poseTemplateUrl!
        }
        if self.quality != nil {
            map["Quality"] = self.quality!
        }
        if self.ratio != nil {
            map["Ratio"] = self.ratio!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.tryonType != nil {
            map["TryonType"] = self.tryonType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClothImageUrl"] as? String {
            self.clothImageUrl = value
        }
        if let value = dict["ClothType"] as? String {
            self.clothType = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["ModelImageUrl"] as? String {
            self.modelImageUrl = value
        }
        if let value = dict["ModelTemplateUrl"] as? String {
            self.modelTemplateUrl = value
        }
        if let value = dict["PoseTemplateUrl"] as? String {
            self.poseTemplateUrl = value
        }
        if let value = dict["Quality"] as? String {
            self.quality = value
        }
        if let value = dict["Ratio"] as? String {
            self.ratio = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["TryonType"] as? String {
            self.tryonType = value
        }
    }
}

public class AiTryOnResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class UsageMap : Tea.TeaModel {
            public var processedImageCount: Int64?

            public var resolution: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.processedImageCount != nil {
                    map["ProcessedImageCount"] = self.processedImageCount!
                }
                if self.resolution != nil {
                    map["Resolution"] = self.resolution!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ProcessedImageCount"] as? Int64 {
                    self.processedImageCount = value
                }
                if let value = dict["Resolution"] as? String {
                    self.resolution = value
                }
            }
        }
        public var imageHeight: String?

        public var imageUrl: String?

        public var imageWidth: String?

        public var usageMap: AiTryOnResponseBody.Data.UsageMap?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.usageMap?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.imageHeight != nil {
                map["ImageHeight"] = self.imageHeight!
            }
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.imageWidth != nil {
                map["ImageWidth"] = self.imageWidth!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ImageHeight"] as? String {
                self.imageHeight = value
            }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["ImageWidth"] as? String {
                self.imageWidth = value
            }
            if let value = dict["UsageMap"] as? [String: Any?] {
                var model = AiTryOnResponseBody.Data.UsageMap()
                model.fromMap(value)
                self.usageMap = model
            }
        }
    }
    public var code: String?

    public var data: AiTryOnResponseBody.Data?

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
            var model = AiTryOnResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class AiTryOnResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AiTryOnResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AiTryOnResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class AssetOptimizeLiteRequest : Tea.TeaModel {
    public var glossary: String?

    public var includingProductArea: Bool?

    public var needTrans: Bool?

    public var productUrl: String?

    public var sourceLanguage: String?

    public var sourcePlatform: String?

    public var targetLanguage: String?

    public var targetPlatform: String?

    public var translatingBrandInTheProduct: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.needTrans != nil {
            map["NeedTrans"] = self.needTrans!
        }
        if self.productUrl != nil {
            map["ProductUrl"] = self.productUrl!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourcePlatform != nil {
            map["SourcePlatform"] = self.sourcePlatform!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.targetPlatform != nil {
            map["TargetPlatform"] = self.targetPlatform!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["NeedTrans"] as? Bool {
            self.needTrans = value
        }
        if let value = dict["ProductUrl"] as? String {
            self.productUrl = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourcePlatform"] as? String {
            self.sourcePlatform = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TargetPlatform"] as? String {
            self.targetPlatform = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
    }
}

public class AssetOptimizeLiteResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: AssetOptimizeLiteResponseBody.Data?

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
            var model = AssetOptimizeLiteResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class AssetOptimizeLiteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AssetOptimizeLiteResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AssetOptimizeLiteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class AssetOptimizeProRequest : Tea.TeaModel {
    public var columnNameList: [String]?

    public var glossary: String?

    public var includingProductArea: Bool?

    public var languageModel: String?

    public var needTrans: Bool?

    public var productUrl: String?

    public var sourceLanguage: String?

    public var sourcePlatform: String?

    public var targetLanguage: String?

    public var targetPlatform: String?

    public var threshold: Double?

    public var translatingBrandInTheProduct: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.columnNameList != nil {
            map["ColumnNameList"] = self.columnNameList!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.languageModel != nil {
            map["LanguageModel"] = self.languageModel!
        }
        if self.needTrans != nil {
            map["NeedTrans"] = self.needTrans!
        }
        if self.productUrl != nil {
            map["ProductUrl"] = self.productUrl!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourcePlatform != nil {
            map["SourcePlatform"] = self.sourcePlatform!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.targetPlatform != nil {
            map["TargetPlatform"] = self.targetPlatform!
        }
        if self.threshold != nil {
            map["Threshold"] = self.threshold!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ColumnNameList"] as? [String] {
            self.columnNameList = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["LanguageModel"] as? String {
            self.languageModel = value
        }
        if let value = dict["NeedTrans"] as? Bool {
            self.needTrans = value
        }
        if let value = dict["ProductUrl"] as? String {
            self.productUrl = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourcePlatform"] as? String {
            self.sourcePlatform = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TargetPlatform"] as? String {
            self.targetPlatform = value
        }
        if let value = dict["Threshold"] as? Double {
            self.threshold = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
    }
}

public class AssetOptimizeProShrinkRequest : Tea.TeaModel {
    public var columnNameListShrink: String?

    public var glossary: String?

    public var includingProductArea: Bool?

    public var languageModel: String?

    public var needTrans: Bool?

    public var productUrl: String?

    public var sourceLanguage: String?

    public var sourcePlatform: String?

    public var targetLanguage: String?

    public var targetPlatform: String?

    public var threshold: Double?

    public var translatingBrandInTheProduct: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.columnNameListShrink != nil {
            map["ColumnNameList"] = self.columnNameListShrink!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.languageModel != nil {
            map["LanguageModel"] = self.languageModel!
        }
        if self.needTrans != nil {
            map["NeedTrans"] = self.needTrans!
        }
        if self.productUrl != nil {
            map["ProductUrl"] = self.productUrl!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourcePlatform != nil {
            map["SourcePlatform"] = self.sourcePlatform!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.targetPlatform != nil {
            map["TargetPlatform"] = self.targetPlatform!
        }
        if self.threshold != nil {
            map["Threshold"] = self.threshold!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ColumnNameList"] as? String {
            self.columnNameListShrink = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["LanguageModel"] as? String {
            self.languageModel = value
        }
        if let value = dict["NeedTrans"] as? Bool {
            self.needTrans = value
        }
        if let value = dict["ProductUrl"] as? String {
            self.productUrl = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourcePlatform"] as? String {
            self.sourcePlatform = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TargetPlatform"] as? String {
            self.targetPlatform = value
        }
        if let value = dict["Threshold"] as? Double {
            self.threshold = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
    }
}

public class AssetOptimizeProResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: AssetOptimizeProResponseBody.Data?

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
            var model = AssetOptimizeProResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class AssetOptimizeProResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AssetOptimizeProResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = AssetOptimizeProResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CategoryAttributeMatchRequest : Tea.TeaModel {
    public var description_: String?

    public var imageUrl: [String]?

    public var itemSpec: String?

    public var sku: String?

    public var sourceCategory: String?

    public var sourcePlatform: String?

    public var targetPlatform: String?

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
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.itemSpec != nil {
            map["ItemSpec"] = self.itemSpec!
        }
        if self.sku != nil {
            map["Sku"] = self.sku!
        }
        if self.sourceCategory != nil {
            map["SourceCategory"] = self.sourceCategory!
        }
        if self.sourcePlatform != nil {
            map["SourcePlatform"] = self.sourcePlatform!
        }
        if self.targetPlatform != nil {
            map["TargetPlatform"] = self.targetPlatform!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["ImageUrl"] as? [String] {
            self.imageUrl = value
        }
        if let value = dict["ItemSpec"] as? String {
            self.itemSpec = value
        }
        if let value = dict["Sku"] as? String {
            self.sku = value
        }
        if let value = dict["SourceCategory"] as? String {
            self.sourceCategory = value
        }
        if let value = dict["SourcePlatform"] as? String {
            self.sourcePlatform = value
        }
        if let value = dict["TargetPlatform"] as? String {
            self.targetPlatform = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class CategoryAttributeMatchShrinkRequest : Tea.TeaModel {
    public var description_: String?

    public var imageUrlShrink: String?

    public var itemSpec: String?

    public var sku: String?

    public var sourceCategory: String?

    public var sourcePlatform: String?

    public var targetPlatform: String?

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
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.imageUrlShrink != nil {
            map["ImageUrl"] = self.imageUrlShrink!
        }
        if self.itemSpec != nil {
            map["ItemSpec"] = self.itemSpec!
        }
        if self.sku != nil {
            map["Sku"] = self.sku!
        }
        if self.sourceCategory != nil {
            map["SourceCategory"] = self.sourceCategory!
        }
        if self.sourcePlatform != nil {
            map["SourcePlatform"] = self.sourcePlatform!
        }
        if self.targetPlatform != nil {
            map["TargetPlatform"] = self.targetPlatform!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrlShrink = value
        }
        if let value = dict["ItemSpec"] as? String {
            self.itemSpec = value
        }
        if let value = dict["Sku"] as? String {
            self.sku = value
        }
        if let value = dict["SourceCategory"] as? String {
            self.sourceCategory = value
        }
        if let value = dict["SourcePlatform"] as? String {
            self.sourcePlatform = value
        }
        if let value = dict["TargetPlatform"] as? String {
            self.targetPlatform = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class CategoryAttributeMatchResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Attributes : Tea.TeaModel {
            public var attrId: Int32?

            public var confidence: Int32?

            public var inputType: String?

            public var matched: Bool?

            public var name: String?

            public var nameEn: String?

            public var reason: String?

            public var selectedValues: [String]?

            public var selectedVids: [Int32]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.attrId != nil {
                    map["AttrId"] = self.attrId!
                }
                if self.confidence != nil {
                    map["Confidence"] = self.confidence!
                }
                if self.inputType != nil {
                    map["InputType"] = self.inputType!
                }
                if self.matched != nil {
                    map["Matched"] = self.matched!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.nameEn != nil {
                    map["NameEn"] = self.nameEn!
                }
                if self.reason != nil {
                    map["Reason"] = self.reason!
                }
                if self.selectedValues != nil {
                    map["SelectedValues"] = self.selectedValues!
                }
                if self.selectedVids != nil {
                    map["SelectedVids"] = self.selectedVids!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AttrId"] as? Int32 {
                    self.attrId = value
                }
                if let value = dict["Confidence"] as? Int32 {
                    self.confidence = value
                }
                if let value = dict["InputType"] as? String {
                    self.inputType = value
                }
                if let value = dict["Matched"] as? Bool {
                    self.matched = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["NameEn"] as? String {
                    self.nameEn = value
                }
                if let value = dict["Reason"] as? String {
                    self.reason = value
                }
                if let value = dict["SelectedValues"] as? [String] {
                    self.selectedValues = value
                }
                if let value = dict["SelectedVids"] as? [Int32] {
                    self.selectedVids = value
                }
            }
        }
        public class UsageMap : Tea.TeaModel {
            public var processingCount: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.processingCount != nil {
                    map["ProcessingCount"] = self.processingCount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ProcessingCount"] as? Int32 {
                    self.processingCount = value
                }
            }
        }
        public var attributes: [CategoryAttributeMatchResponseBody.Data.Attributes]?

        public var categoryId: Int32?

        public var categoryName: String?

        public var categoryPath: String?

        public var filledCount: Int32?

        public var matched: Bool?

        public var totalAttributes: Int32?

        public var usageMap: CategoryAttributeMatchResponseBody.Data.UsageMap?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.usageMap?.validate()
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
            if self.categoryId != nil {
                map["CategoryId"] = self.categoryId!
            }
            if self.categoryName != nil {
                map["CategoryName"] = self.categoryName!
            }
            if self.categoryPath != nil {
                map["CategoryPath"] = self.categoryPath!
            }
            if self.filledCount != nil {
                map["FilledCount"] = self.filledCount!
            }
            if self.matched != nil {
                map["Matched"] = self.matched!
            }
            if self.totalAttributes != nil {
                map["TotalAttributes"] = self.totalAttributes!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Attributes"] as? [Any?] {
                var tmp : [CategoryAttributeMatchResponseBody.Data.Attributes] = []
                for v in value {
                    if v != nil {
                        var model = CategoryAttributeMatchResponseBody.Data.Attributes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.attributes = tmp
            }
            if let value = dict["CategoryId"] as? Int32 {
                self.categoryId = value
            }
            if let value = dict["CategoryName"] as? String {
                self.categoryName = value
            }
            if let value = dict["CategoryPath"] as? String {
                self.categoryPath = value
            }
            if let value = dict["FilledCount"] as? Int32 {
                self.filledCount = value
            }
            if let value = dict["Matched"] as? Bool {
                self.matched = value
            }
            if let value = dict["TotalAttributes"] as? Int32 {
                self.totalAttributes = value
            }
            if let value = dict["UsageMap"] as? [String: Any?] {
                var model = CategoryAttributeMatchResponseBody.Data.UsageMap()
                model.fromMap(value)
                self.usageMap = model
            }
        }
    }
    public var code: String?

    public var data: CategoryAttributeMatchResponseBody.Data?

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
            var model = CategoryAttributeMatchResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class CategoryAttributeMatchResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CategoryAttributeMatchResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CategoryAttributeMatchResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CategoryMatchRequest : Tea.TeaModel {
    public var description_: String?

    public var itemSpec: String?

    public var sku: String?

    public var sourceCategory: String?

    public var sourcePlatform: String?

    public var targetPlatform: String?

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
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.itemSpec != nil {
            map["ItemSpec"] = self.itemSpec!
        }
        if self.sku != nil {
            map["Sku"] = self.sku!
        }
        if self.sourceCategory != nil {
            map["SourceCategory"] = self.sourceCategory!
        }
        if self.sourcePlatform != nil {
            map["SourcePlatform"] = self.sourcePlatform!
        }
        if self.targetPlatform != nil {
            map["TargetPlatform"] = self.targetPlatform!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["ItemSpec"] as? String {
            self.itemSpec = value
        }
        if let value = dict["Sku"] as? String {
            self.sku = value
        }
        if let value = dict["SourceCategory"] as? String {
            self.sourceCategory = value
        }
        if let value = dict["SourcePlatform"] as? String {
            self.sourcePlatform = value
        }
        if let value = dict["TargetPlatform"] as? String {
            self.targetPlatform = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class CategoryMatchResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var categoryId: String?

        public var categoryName: String?

        public var categoryPath: String?

        public var confidence: Int32?

        public var matchSuccessful: Bool?

        public var reason: String?

        public var usageMap: [String: Int32]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.categoryId != nil {
                map["CategoryId"] = self.categoryId!
            }
            if self.categoryName != nil {
                map["CategoryName"] = self.categoryName!
            }
            if self.categoryPath != nil {
                map["CategoryPath"] = self.categoryPath!
            }
            if self.confidence != nil {
                map["Confidence"] = self.confidence!
            }
            if self.matchSuccessful != nil {
                map["MatchSuccessful"] = self.matchSuccessful!
            }
            if self.reason != nil {
                map["Reason"] = self.reason!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CategoryId"] as? String {
                self.categoryId = value
            }
            if let value = dict["CategoryName"] as? String {
                self.categoryName = value
            }
            if let value = dict["CategoryPath"] as? String {
                self.categoryPath = value
            }
            if let value = dict["Confidence"] as? Int32 {
                self.confidence = value
            }
            if let value = dict["MatchSuccessful"] as? Bool {
                self.matchSuccessful = value
            }
            if let value = dict["Reason"] as? String {
                self.reason = value
            }
            if let value = dict["UsageMap"] as? [String: Int32] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: CategoryMatchResponseBody.Data?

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
            var model = CategoryMatchResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class CategoryMatchResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CategoryMatchResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CategoryMatchResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteDisplayKnowledgeRequest : Tea.TeaModel {
    public var ragId: String?

    public var recordIds: [Int64]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.recordIds != nil {
            map["RecordIds"] = self.recordIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["RecordIds"] as? [Int64] {
            self.recordIds = value
        }
    }
}

public class DeleteDisplayKnowledgeShrinkRequest : Tea.TeaModel {
    public var ragId: String?

    public var recordIdsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.recordIdsShrink != nil {
            map["RecordIds"] = self.recordIdsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["RecordIds"] as? String {
            self.recordIdsShrink = value
        }
    }
}

public class DeleteDisplayKnowledgeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Results : Tea.TeaModel {
            public var errorCode: String?

            public var errorMessage: String?

            public var index: Int32?

            public var recordId: Int64?

            public var skuId: String?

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
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["ErrorMessage"] = self.errorMessage!
                }
                if self.index != nil {
                    map["Index"] = self.index!
                }
                if self.recordId != nil {
                    map["RecordId"] = self.recordId!
                }
                if self.skuId != nil {
                    map["SkuId"] = self.skuId!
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
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["Index"] as? Int32 {
                    self.index = value
                }
                if let value = dict["RecordId"] as? Int64 {
                    self.recordId = value
                }
                if let value = dict["SkuId"] as? String {
                    self.skuId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["Success"] as? Bool {
                    self.success = value
                }
            }
        }
        public var acceptedCount: Int32?

        public var errorCode: String?

        public var errorMessage: String?

        public var failedCount: Int32?

        public var knowledgeBaseStatus: String?

        public var ragId: String?

        public var remainingCount: Int32?

        public var results: [DeleteDisplayKnowledgeResponseBody.Data.Results]?

        public var success: Bool?

        public var taskId: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.acceptedCount != nil {
                map["AcceptedCount"] = self.acceptedCount!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.failedCount != nil {
                map["FailedCount"] = self.failedCount!
            }
            if self.knowledgeBaseStatus != nil {
                map["KnowledgeBaseStatus"] = self.knowledgeBaseStatus!
            }
            if self.ragId != nil {
                map["RagId"] = self.ragId!
            }
            if self.remainingCount != nil {
                map["RemainingCount"] = self.remainingCount!
            }
            if self.results != nil {
                var tmp : [Any] = []
                for k in self.results! {
                    tmp.append(k.toMap())
                }
                map["Results"] = tmp
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AcceptedCount"] as? Int32 {
                self.acceptedCount = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["FailedCount"] as? Int32 {
                self.failedCount = value
            }
            if let value = dict["KnowledgeBaseStatus"] as? String {
                self.knowledgeBaseStatus = value
            }
            if let value = dict["RagId"] as? String {
                self.ragId = value
            }
            if let value = dict["RemainingCount"] as? Int32 {
                self.remainingCount = value
            }
            if let value = dict["Results"] as? [Any?] {
                var tmp : [DeleteDisplayKnowledgeResponseBody.Data.Results] = []
                for v in value {
                    if v != nil {
                        var model = DeleteDisplayKnowledgeResponseBody.Data.Results()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.results = tmp
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: DeleteDisplayKnowledgeResponseBody.Data?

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
            var model = DeleteDisplayKnowledgeResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class DeleteDisplayKnowledgeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteDisplayKnowledgeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteDisplayKnowledgeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DiduiAreaDeductionRequest : Tea.TeaModel {
    public class Products : Tea.TeaModel {
        public class Boxes : Tea.TeaModel {
            public var bottom: Double?

            public var left_: Double?

            public var right_: Double?

            public var top: Double?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bottom != nil {
                    map["Bottom"] = self.bottom!
                }
                if self.left_ != nil {
                    map["Left"] = self.left_!
                }
                if self.right_ != nil {
                    map["Right"] = self.right_!
                }
                if self.top != nil {
                    map["Top"] = self.top!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Bottom"] as? Double {
                    self.bottom = value
                }
                if let value = dict["Left"] as? Double {
                    self.left_ = value
                }
                if let value = dict["Right"] as? Double {
                    self.right_ = value
                }
                if let value = dict["Top"] as? Double {
                    self.top = value
                }
            }
        }
        public var boxes: [DiduiAreaDeductionRequest.Products.Boxes]?

        public var skuId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.boxes != nil {
                var tmp : [Any] = []
                for k in self.boxes! {
                    tmp.append(k.toMap())
                }
                map["Boxes"] = tmp
            }
            if self.skuId != nil {
                map["SkuId"] = self.skuId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Boxes"] as? [Any?] {
                var tmp : [DiduiAreaDeductionRequest.Products.Boxes] = []
                for v in value {
                    if v != nil {
                        var model = DiduiAreaDeductionRequest.Products.Boxes()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.boxes = tmp
            }
            if let value = dict["SkuId"] as? String {
                self.skuId = value
            }
        }
    }
    public var products: [DiduiAreaDeductionRequest.Products]?

    public var ragId: String?

    public var reqId: String?

    public var targetImageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.products != nil {
            var tmp : [Any] = []
            for k in self.products! {
                tmp.append(k.toMap())
            }
            map["Products"] = tmp
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.reqId != nil {
            map["ReqId"] = self.reqId!
        }
        if self.targetImageUrl != nil {
            map["TargetImageUrl"] = self.targetImageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Products"] as? [Any?] {
            var tmp : [DiduiAreaDeductionRequest.Products] = []
            for v in value {
                if v != nil {
                    var model = DiduiAreaDeductionRequest.Products()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.products = tmp
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["ReqId"] as? String {
            self.reqId = value
        }
        if let value = dict["TargetImageUrl"] as? String {
            self.targetImageUrl = value
        }
    }
}

public class DiduiAreaDeductionShrinkRequest : Tea.TeaModel {
    public var productsShrink: String?

    public var ragId: String?

    public var reqId: String?

    public var targetImageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.productsShrink != nil {
            map["Products"] = self.productsShrink!
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.reqId != nil {
            map["ReqId"] = self.reqId!
        }
        if self.targetImageUrl != nil {
            map["TargetImageUrl"] = self.targetImageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Products"] as? String {
            self.productsShrink = value
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["ReqId"] as? String {
            self.reqId = value
        }
        if let value = dict["TargetImageUrl"] as? String {
            self.targetImageUrl = value
        }
    }
}

public class DiduiAreaDeductionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Stage4AreaLabel : Tea.TeaModel {
                public var areaM2: Double?

                public var leftEdgeM: Double?

                public var rightEdgeM: Double?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.areaM2 != nil {
                        map["AreaM2"] = self.areaM2!
                    }
                    if self.leftEdgeM != nil {
                        map["LeftEdgeM"] = self.leftEdgeM!
                    }
                    if self.rightEdgeM != nil {
                        map["RightEdgeM"] = self.rightEdgeM!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AreaM2"] as? Double {
                        self.areaM2 = value
                    }
                    if let value = dict["LeftEdgeM"] as? Double {
                        self.leftEdgeM = value
                    }
                    if let value = dict["RightEdgeM"] as? Double {
                        self.rightEdgeM = value
                    }
                }
            }
            public var stage4AreaLabel: DiduiAreaDeductionResponseBody.Data.Result.Stage4AreaLabel?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.stage4AreaLabel?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.stage4AreaLabel != nil {
                    map["Stage4AreaLabel"] = self.stage4AreaLabel?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Stage4AreaLabel"] as? [String: Any?] {
                    var model = DiduiAreaDeductionResponseBody.Data.Result.Stage4AreaLabel()
                    model.fromMap(value)
                    self.stage4AreaLabel = model
                }
            }
        }
        public var attempts: Int32?

        public var code: String?

        public var httpStatus: Int32?

        public var latencyMs: Int64?

        public var message: String?

        public var modelRequestId: String?

        public var reqId: String?

        public var result: DiduiAreaDeductionResponseBody.Data.Result?

        public var status: String?

        public var success: Bool?

        public var usageMap: [String: Int64]?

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
            if self.attempts != nil {
                map["Attempts"] = self.attempts!
            }
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.httpStatus != nil {
                map["HttpStatus"] = self.httpStatus!
            }
            if self.latencyMs != nil {
                map["LatencyMs"] = self.latencyMs!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.modelRequestId != nil {
                map["ModelRequestId"] = self.modelRequestId!
            }
            if self.reqId != nil {
                map["ReqId"] = self.reqId!
            }
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Attempts"] as? Int32 {
                self.attempts = value
            }
            if let value = dict["Code"] as? String {
                self.code = value
            }
            if let value = dict["HttpStatus"] as? Int32 {
                self.httpStatus = value
            }
            if let value = dict["LatencyMs"] as? Int64 {
                self.latencyMs = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["ModelRequestId"] as? String {
                self.modelRequestId = value
            }
            if let value = dict["ReqId"] as? String {
                self.reqId = value
            }
            if let value = dict["Result"] as? [String: Any?] {
                var model = DiduiAreaDeductionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: DiduiAreaDeductionResponseBody.Data?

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
            var model = DiduiAreaDeductionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class DiduiAreaDeductionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DiduiAreaDeductionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DiduiAreaDeductionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DiduiAreaDeductionProRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var ragId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
    }
}

public class DiduiAreaDeductionProResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: DiduiAreaDeductionProResponseBody.Data?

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
            var model = DiduiAreaDeductionProResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class DiduiAreaDeductionProResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DiduiAreaDeductionProResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DiduiAreaDeductionProResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DocumentTranslateRequest : Tea.TeaModel {
    public var fileType: String?

    public var glossary: String?

    public var targetLanguage: String?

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
        if self.fileType != nil {
            map["FileType"] = self.fileType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.url != nil {
            map["Url"] = self.url!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FileType"] as? String {
            self.fileType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["Url"] as? String {
            self.url = value
        }
    }
}

public class DocumentTranslateResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: DocumentTranslateResponseBody.Data?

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
            var model = DocumentTranslateResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class DocumentTranslateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DocumentTranslateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DocumentTranslateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EcomVideoRecreationRequest : Tea.TeaModel {
    public class Input : Tea.TeaModel {
        public class ProductInfo : Tea.TeaModel {
            public var category: String?

            public var detail: String?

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
                if self.category != nil {
                    map["Category"] = self.category!
                }
                if self.detail != nil {
                    map["Detail"] = self.detail!
                }
                if self.title != nil {
                    map["Title"] = self.title!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Category"] as? String {
                    self.category = value
                }
                if let value = dict["Detail"] as? String {
                    self.detail = value
                }
                if let value = dict["Title"] as? String {
                    self.title = value
                }
            }
        }
        public var changeDescription: String?

        public var mode: String?

        public var personReferenceImageUrls: [String]?

        public var productImageUrls: [String]?

        public var productInfo: EcomVideoRecreationRequest.Input.ProductInfo?

        public var recreateMode: String?

        public var sourceVideoUrl: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.productInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.changeDescription != nil {
                map["ChangeDescription"] = self.changeDescription!
            }
            if self.mode != nil {
                map["Mode"] = self.mode!
            }
            if self.personReferenceImageUrls != nil {
                map["PersonReferenceImageUrls"] = self.personReferenceImageUrls!
            }
            if self.productImageUrls != nil {
                map["ProductImageUrls"] = self.productImageUrls!
            }
            if self.productInfo != nil {
                map["ProductInfo"] = self.productInfo?.toMap()
            }
            if self.recreateMode != nil {
                map["RecreateMode"] = self.recreateMode!
            }
            if self.sourceVideoUrl != nil {
                map["SourceVideoUrl"] = self.sourceVideoUrl!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ChangeDescription"] as? String {
                self.changeDescription = value
            }
            if let value = dict["Mode"] as? String {
                self.mode = value
            }
            if let value = dict["PersonReferenceImageUrls"] as? [String] {
                self.personReferenceImageUrls = value
            }
            if let value = dict["ProductImageUrls"] as? [String] {
                self.productImageUrls = value
            }
            if let value = dict["ProductInfo"] as? [String: Any?] {
                var model = EcomVideoRecreationRequest.Input.ProductInfo()
                model.fromMap(value)
                self.productInfo = model
            }
            if let value = dict["RecreateMode"] as? String {
                self.recreateMode = value
            }
            if let value = dict["SourceVideoUrl"] as? String {
                self.sourceVideoUrl = value
            }
        }
    }
    public class Output : Tea.TeaModel {
        public class Subtitles : Tea.TeaModel {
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
                if self.enabled != nil {
                    map["Enabled"] = self.enabled!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Enabled"] as? Bool {
                    self.enabled = value
                }
            }
        }
        public var duration: Int32?

        public var quality: String?

        public var ratio: String?

        public var subtitles: EcomVideoRecreationRequest.Output.Subtitles?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.subtitles?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.duration != nil {
                map["Duration"] = self.duration!
            }
            if self.quality != nil {
                map["Quality"] = self.quality!
            }
            if self.ratio != nil {
                map["Ratio"] = self.ratio!
            }
            if self.subtitles != nil {
                map["Subtitles"] = self.subtitles?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["Quality"] as? String {
                self.quality = value
            }
            if let value = dict["Ratio"] as? String {
                self.ratio = value
            }
            if let value = dict["Subtitles"] as? [String: Any?] {
                var model = EcomVideoRecreationRequest.Output.Subtitles()
                model.fromMap(value)
                self.subtitles = model
            }
        }
    }
    public var input: EcomVideoRecreationRequest.Input?

    public var output: EcomVideoRecreationRequest.Output?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.input?.validate()
        try self.output?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.input != nil {
            map["Input"] = self.input?.toMap()
        }
        if self.output != nil {
            map["Output"] = self.output?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Input"] as? [String: Any?] {
            var model = EcomVideoRecreationRequest.Input()
            model.fromMap(value)
            self.input = model
        }
        if let value = dict["Output"] as? [String: Any?] {
            var model = EcomVideoRecreationRequest.Output()
            model.fromMap(value)
            self.output = model
        }
    }
}

public class EcomVideoRecreationShrinkRequest : Tea.TeaModel {
    public var inputShrink: String?

    public var outputShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.inputShrink != nil {
            map["Input"] = self.inputShrink!
        }
        if self.outputShrink != nil {
            map["Output"] = self.outputShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Input"] as? String {
            self.inputShrink = value
        }
        if let value = dict["Output"] as? String {
            self.outputShrink = value
        }
    }
}

public class EcomVideoRecreationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: EcomVideoRecreationResponseBody.Data?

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
            var model = EcomVideoRecreationResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class EcomVideoRecreationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EcomVideoRecreationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = EcomVideoRecreationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GeneralImageGenerationRequest : Tea.TeaModel {
    public var jobType: String?

    public var mode: String?

    public var n: Int32?

    public var operation: String?

    public var prompt: String?

    public var promptExtend: Bool?

    public var ratio: String?

    public var referenceUrl: [String]?

    public var resolution: String?

    public var scene: String?

    public var watermark: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.n != nil {
            map["N"] = self.n!
        }
        if self.operation != nil {
            map["Operation"] = self.operation!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.promptExtend != nil {
            map["PromptExtend"] = self.promptExtend!
        }
        if self.ratio != nil {
            map["Ratio"] = self.ratio!
        }
        if self.referenceUrl != nil {
            map["ReferenceUrl"] = self.referenceUrl!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.scene != nil {
            map["Scene"] = self.scene!
        }
        if self.watermark != nil {
            map["Watermark"] = self.watermark!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["N"] as? Int32 {
            self.n = value
        }
        if let value = dict["Operation"] as? String {
            self.operation = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["PromptExtend"] as? Bool {
            self.promptExtend = value
        }
        if let value = dict["Ratio"] as? String {
            self.ratio = value
        }
        if let value = dict["ReferenceUrl"] as? [String] {
            self.referenceUrl = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["Scene"] as? String {
            self.scene = value
        }
        if let value = dict["Watermark"] as? Bool {
            self.watermark = value
        }
    }
}

public class GeneralImageGenerationShrinkRequest : Tea.TeaModel {
    public var jobType: String?

    public var mode: String?

    public var n: Int32?

    public var operation: String?

    public var prompt: String?

    public var promptExtend: Bool?

    public var ratio: String?

    public var referenceUrlShrink: String?

    public var resolution: String?

    public var scene: String?

    public var watermark: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.n != nil {
            map["N"] = self.n!
        }
        if self.operation != nil {
            map["Operation"] = self.operation!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.promptExtend != nil {
            map["PromptExtend"] = self.promptExtend!
        }
        if self.ratio != nil {
            map["Ratio"] = self.ratio!
        }
        if self.referenceUrlShrink != nil {
            map["ReferenceUrl"] = self.referenceUrlShrink!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.scene != nil {
            map["Scene"] = self.scene!
        }
        if self.watermark != nil {
            map["Watermark"] = self.watermark!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["N"] as? Int32 {
            self.n = value
        }
        if let value = dict["Operation"] as? String {
            self.operation = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["PromptExtend"] as? Bool {
            self.promptExtend = value
        }
        if let value = dict["Ratio"] as? String {
            self.ratio = value
        }
        if let value = dict["ReferenceUrl"] as? String {
            self.referenceUrlShrink = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["Scene"] as? String {
            self.scene = value
        }
        if let value = dict["Watermark"] as? Bool {
            self.watermark = value
        }
    }
}

public class GeneralImageGenerationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: GeneralImageGenerationResponseBody.Data?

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
            var model = GeneralImageGenerationResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class GeneralImageGenerationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GeneralImageGenerationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GeneralImageGenerationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GeneralRephotographyDetectionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class GeneralRephotographyDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public var isFake: Bool?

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
                if self.isFake != nil {
                    map["IsFake"] = self.isFake!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["IsFake"] as? Bool {
                    self.isFake = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: GeneralRephotographyDetectionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = GeneralRephotographyDetectionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: GeneralRephotographyDetectionResponseBody.Data?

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
            var model = GeneralRephotographyDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class GeneralRephotographyDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GeneralRephotographyDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GeneralRephotographyDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GenerateProductContentRequest : Tea.TeaModel {
    public var bulletPointCount: Int32?

    public var contentType: String?

    public var enableTranslation: Bool?

    public var maxLength: Int32?

    public var minLength: Int32?

    public var operation: String?

    public var platform: String?

    public var productAttributes: String?

    public var productCategory: String?

    public var prompt: String?

    public var sourceLanguage: String?

    public var sourceText: String?

    public var targetLanguage: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bulletPointCount != nil {
            map["BulletPointCount"] = self.bulletPointCount!
        }
        if self.contentType != nil {
            map["ContentType"] = self.contentType!
        }
        if self.enableTranslation != nil {
            map["EnableTranslation"] = self.enableTranslation!
        }
        if self.maxLength != nil {
            map["MaxLength"] = self.maxLength!
        }
        if self.minLength != nil {
            map["MinLength"] = self.minLength!
        }
        if self.operation != nil {
            map["Operation"] = self.operation!
        }
        if self.platform != nil {
            map["Platform"] = self.platform!
        }
        if self.productAttributes != nil {
            map["ProductAttributes"] = self.productAttributes!
        }
        if self.productCategory != nil {
            map["ProductCategory"] = self.productCategory!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceText != nil {
            map["SourceText"] = self.sourceText!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BulletPointCount"] as? Int32 {
            self.bulletPointCount = value
        }
        if let value = dict["ContentType"] as? String {
            self.contentType = value
        }
        if let value = dict["EnableTranslation"] as? Bool {
            self.enableTranslation = value
        }
        if let value = dict["MaxLength"] as? Int32 {
            self.maxLength = value
        }
        if let value = dict["MinLength"] as? Int32 {
            self.minLength = value
        }
        if let value = dict["Operation"] as? String {
            self.operation = value
        }
        if let value = dict["Platform"] as? String {
            self.platform = value
        }
        if let value = dict["ProductAttributes"] as? String {
            self.productAttributes = value
        }
        if let value = dict["ProductCategory"] as? String {
            self.productCategory = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceText"] as? String {
            self.sourceText = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
    }
}

public class GenerateProductContentResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var contentType: String?

        public var length: Int32?

        public var outputLanguage: String?

        public var pointLengths: [Int32]?

        public var points: [String]?

        public var text: String?

        public var usageMap: [String: Int32]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.contentType != nil {
                map["ContentType"] = self.contentType!
            }
            if self.length != nil {
                map["Length"] = self.length!
            }
            if self.outputLanguage != nil {
                map["OutputLanguage"] = self.outputLanguage!
            }
            if self.pointLengths != nil {
                map["PointLengths"] = self.pointLengths!
            }
            if self.points != nil {
                map["Points"] = self.points!
            }
            if self.text != nil {
                map["Text"] = self.text!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ContentType"] as? String {
                self.contentType = value
            }
            if let value = dict["Length"] as? Int32 {
                self.length = value
            }
            if let value = dict["OutputLanguage"] as? String {
                self.outputLanguage = value
            }
            if let value = dict["PointLengths"] as? [Int32] {
                self.pointLengths = value
            }
            if let value = dict["Points"] as? [String] {
                self.points = value
            }
            if let value = dict["Text"] as? String {
                self.text = value
            }
            if let value = dict["UsageMap"] as? [String: Int32] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: GenerateProductContentResponseBody.Data?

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
            var model = GenerateProductContentResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class GenerateProductContentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GenerateProductContentResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GenerateProductContentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageCroppingRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var targetHeight: Int32?

    public var targetWidth: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.targetHeight != nil {
            map["TargetHeight"] = self.targetHeight!
        }
        if self.targetWidth != nil {
            map["TargetWidth"] = self.targetWidth!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["TargetHeight"] as? Int32 {
            self.targetHeight = value
        }
        if let value = dict["TargetWidth"] as? Int32 {
            self.targetWidth = value
        }
    }
}

public class ImageCroppingResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var height: Int32?

        public var imageUrl: String?

        public var usageMap: [String: Int64]?

        public var width: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.height != nil {
                map["Height"] = self.height!
            }
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            if self.width != nil {
                map["Width"] = self.width!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Height"] as? Int32 {
                self.height = value
            }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
            if let value = dict["Width"] as? Int32 {
                self.width = value
            }
        }
    }
    public var code: String?

    public var data: ImageCroppingResponseBody.Data?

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
            var model = ImageCroppingResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageCroppingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageCroppingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageCroppingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageMattingRequest : Tea.TeaModel {
    public var backGroundType: String?

    public var bgColor: String?

    public var imageUrl: String?

    public var targetHeight: Int32?

    public var targetWidth: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.backGroundType != nil {
            map["BackGroundType"] = self.backGroundType!
        }
        if self.bgColor != nil {
            map["BgColor"] = self.bgColor!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.targetHeight != nil {
            map["TargetHeight"] = self.targetHeight!
        }
        if self.targetWidth != nil {
            map["TargetWidth"] = self.targetWidth!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackGroundType"] as? String {
            self.backGroundType = value
        }
        if let value = dict["BgColor"] as? String {
            self.bgColor = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["TargetHeight"] as? Int32 {
            self.targetHeight = value
        }
        if let value = dict["TargetWidth"] as? Int32 {
            self.targetWidth = value
        }
    }
}

public class ImageMattingResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var height: Int32?

        public var imageUrl: String?

        public var score: Double?

        public var structData: Any?

        public var usageMap: [String: Int64]?

        public var width: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.height != nil {
                map["Height"] = self.height!
            }
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.score != nil {
                map["Score"] = self.score!
            }
            if self.structData != nil {
                map["StructData"] = self.structData!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            if self.width != nil {
                map["Width"] = self.width!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Height"] as? Int32 {
                self.height = value
            }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["Score"] as? Double {
                self.score = value
            }
            if let value = dict["StructData"] as? Any {
                self.structData = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
            if let value = dict["Width"] as? Int32 {
                self.width = value
            }
        }
    }
    public var code: String?

    public var data: ImageMattingResponseBody.Data?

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
            var model = ImageMattingResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageMattingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageMattingResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageMattingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageMattingAsyncRequest : Tea.TeaModel {
    public var backGroundType: String?

    public var bgColor: String?

    public var bizId: String?

    public var imageUrl: String?

    public var targetHeight: Int32?

    public var targetWidth: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.backGroundType != nil {
            map["BackGroundType"] = self.backGroundType!
        }
        if self.bgColor != nil {
            map["BgColor"] = self.bgColor!
        }
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.targetHeight != nil {
            map["TargetHeight"] = self.targetHeight!
        }
        if self.targetWidth != nil {
            map["TargetWidth"] = self.targetWidth!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackGroundType"] as? String {
            self.backGroundType = value
        }
        if let value = dict["BgColor"] as? String {
            self.bgColor = value
        }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["TargetHeight"] as? Int32 {
            self.targetHeight = value
        }
        if let value = dict["TargetWidth"] as? Int32 {
            self.targetWidth = value
        }
    }
}

public class ImageMattingAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageMattingAsyncResponseBody.Data?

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
            var model = ImageMattingAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageMattingAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageMattingAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageMattingAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageRecognitionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var nonObjectDetectElements: [Int32]?

    public var objectDetectElements: [Int32]?

    public var returnBorderPixel: Int32?

    public var returnCharacter: Int32?

    public var returnCharacterProp: Int32?

    public var returnProductNum: Int32?

    public var returnProductProp: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.nonObjectDetectElements != nil {
            map["NonObjectDetectElements"] = self.nonObjectDetectElements!
        }
        if self.objectDetectElements != nil {
            map["ObjectDetectElements"] = self.objectDetectElements!
        }
        if self.returnBorderPixel != nil {
            map["ReturnBorderPixel"] = self.returnBorderPixel!
        }
        if self.returnCharacter != nil {
            map["ReturnCharacter"] = self.returnCharacter!
        }
        if self.returnCharacterProp != nil {
            map["ReturnCharacterProp"] = self.returnCharacterProp!
        }
        if self.returnProductNum != nil {
            map["ReturnProductNum"] = self.returnProductNum!
        }
        if self.returnProductProp != nil {
            map["ReturnProductProp"] = self.returnProductProp!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["NonObjectDetectElements"] as? [Int32] {
            self.nonObjectDetectElements = value
        }
        if let value = dict["ObjectDetectElements"] as? [Int32] {
            self.objectDetectElements = value
        }
        if let value = dict["ReturnBorderPixel"] as? Int32 {
            self.returnBorderPixel = value
        }
        if let value = dict["ReturnCharacter"] as? Int32 {
            self.returnCharacter = value
        }
        if let value = dict["ReturnCharacterProp"] as? Int32 {
            self.returnCharacterProp = value
        }
        if let value = dict["ReturnProductNum"] as? Int32 {
            self.returnProductNum = value
        }
        if let value = dict["ReturnProductProp"] as? Int32 {
            self.returnProductProp = value
        }
    }
}

public class ImageRecognitionShrinkRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var nonObjectDetectElementsShrink: String?

    public var objectDetectElementsShrink: String?

    public var returnBorderPixel: Int32?

    public var returnCharacter: Int32?

    public var returnCharacterProp: Int32?

    public var returnProductNum: Int32?

    public var returnProductProp: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.nonObjectDetectElementsShrink != nil {
            map["NonObjectDetectElements"] = self.nonObjectDetectElementsShrink!
        }
        if self.objectDetectElementsShrink != nil {
            map["ObjectDetectElements"] = self.objectDetectElementsShrink!
        }
        if self.returnBorderPixel != nil {
            map["ReturnBorderPixel"] = self.returnBorderPixel!
        }
        if self.returnCharacter != nil {
            map["ReturnCharacter"] = self.returnCharacter!
        }
        if self.returnCharacterProp != nil {
            map["ReturnCharacterProp"] = self.returnCharacterProp!
        }
        if self.returnProductNum != nil {
            map["ReturnProductNum"] = self.returnProductNum!
        }
        if self.returnProductProp != nil {
            map["ReturnProductProp"] = self.returnProductProp!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["NonObjectDetectElements"] as? String {
            self.nonObjectDetectElementsShrink = value
        }
        if let value = dict["ObjectDetectElements"] as? String {
            self.objectDetectElementsShrink = value
        }
        if let value = dict["ReturnBorderPixel"] as? Int32 {
            self.returnBorderPixel = value
        }
        if let value = dict["ReturnCharacter"] as? Int32 {
            self.returnCharacter = value
        }
        if let value = dict["ReturnCharacterProp"] as? Int32 {
            self.returnCharacterProp = value
        }
        if let value = dict["ReturnProductNum"] as? Int32 {
            self.returnProductNum = value
        }
        if let value = dict["ReturnProductProp"] as? Int32 {
            self.returnProductProp = value
        }
    }
}

public class ImageRecognitionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var borderPixel: String?

        public var noobjCharacter: Bool?

        public var noobjLogo: Bool?

        public var noobjNpx: Bool?

        public var noobjWatermark: Bool?

        public var objCharacter: Bool?

        public var objLogo: Bool?

        public var objNpx: Bool?

        public var objWatermark: Bool?

        public var pdNum: Int32?

        public var pdProp: String?

        public var recText: [String]?

        public var textProp: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.borderPixel != nil {
                map["BorderPixel"] = self.borderPixel!
            }
            if self.noobjCharacter != nil {
                map["NoobjCharacter"] = self.noobjCharacter!
            }
            if self.noobjLogo != nil {
                map["NoobjLogo"] = self.noobjLogo!
            }
            if self.noobjNpx != nil {
                map["NoobjNpx"] = self.noobjNpx!
            }
            if self.noobjWatermark != nil {
                map["NoobjWatermark"] = self.noobjWatermark!
            }
            if self.objCharacter != nil {
                map["ObjCharacter"] = self.objCharacter!
            }
            if self.objLogo != nil {
                map["ObjLogo"] = self.objLogo!
            }
            if self.objNpx != nil {
                map["ObjNpx"] = self.objNpx!
            }
            if self.objWatermark != nil {
                map["ObjWatermark"] = self.objWatermark!
            }
            if self.pdNum != nil {
                map["PdNum"] = self.pdNum!
            }
            if self.pdProp != nil {
                map["PdProp"] = self.pdProp!
            }
            if self.recText != nil {
                map["RecText"] = self.recText!
            }
            if self.textProp != nil {
                map["TextProp"] = self.textProp!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BorderPixel"] as? String {
                self.borderPixel = value
            }
            if let value = dict["NoobjCharacter"] as? Bool {
                self.noobjCharacter = value
            }
            if let value = dict["NoobjLogo"] as? Bool {
                self.noobjLogo = value
            }
            if let value = dict["NoobjNpx"] as? Bool {
                self.noobjNpx = value
            }
            if let value = dict["NoobjWatermark"] as? Bool {
                self.noobjWatermark = value
            }
            if let value = dict["ObjCharacter"] as? Bool {
                self.objCharacter = value
            }
            if let value = dict["ObjLogo"] as? Bool {
                self.objLogo = value
            }
            if let value = dict["ObjNpx"] as? Bool {
                self.objNpx = value
            }
            if let value = dict["ObjWatermark"] as? Bool {
                self.objWatermark = value
            }
            if let value = dict["PdNum"] as? Int32 {
                self.pdNum = value
            }
            if let value = dict["PdProp"] as? String {
                self.pdProp = value
            }
            if let value = dict["RecText"] as? [String] {
                self.recText = value
            }
            if let value = dict["TextProp"] as? String {
                self.textProp = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: ImageRecognitionResponseBody.Data?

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
            var model = ImageRecognitionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageRecognitionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageRecognitionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageRecognitionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageRecognitionAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var imageUrl: String?

    public var nonObjectDetectElements: [Int32]?

    public var objectDetectElements: [Int32]?

    public var returnBorderPixel: Int32?

    public var returnCharacter: Int32?

    public var returnCharacterProp: Int32?

    public var returnProductNum: Int32?

    public var returnProductProp: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.nonObjectDetectElements != nil {
            map["NonObjectDetectElements"] = self.nonObjectDetectElements!
        }
        if self.objectDetectElements != nil {
            map["ObjectDetectElements"] = self.objectDetectElements!
        }
        if self.returnBorderPixel != nil {
            map["ReturnBorderPixel"] = self.returnBorderPixel!
        }
        if self.returnCharacter != nil {
            map["ReturnCharacter"] = self.returnCharacter!
        }
        if self.returnCharacterProp != nil {
            map["ReturnCharacterProp"] = self.returnCharacterProp!
        }
        if self.returnProductNum != nil {
            map["ReturnProductNum"] = self.returnProductNum!
        }
        if self.returnProductProp != nil {
            map["ReturnProductProp"] = self.returnProductProp!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["NonObjectDetectElements"] as? [Int32] {
            self.nonObjectDetectElements = value
        }
        if let value = dict["ObjectDetectElements"] as? [Int32] {
            self.objectDetectElements = value
        }
        if let value = dict["ReturnBorderPixel"] as? Int32 {
            self.returnBorderPixel = value
        }
        if let value = dict["ReturnCharacter"] as? Int32 {
            self.returnCharacter = value
        }
        if let value = dict["ReturnCharacterProp"] as? Int32 {
            self.returnCharacterProp = value
        }
        if let value = dict["ReturnProductNum"] as? Int32 {
            self.returnProductNum = value
        }
        if let value = dict["ReturnProductProp"] as? Int32 {
            self.returnProductProp = value
        }
    }
}

public class ImageRecognitionAsyncShrinkRequest : Tea.TeaModel {
    public var bizId: String?

    public var imageUrl: String?

    public var nonObjectDetectElementsShrink: String?

    public var objectDetectElementsShrink: String?

    public var returnBorderPixel: Int32?

    public var returnCharacter: Int32?

    public var returnCharacterProp: Int32?

    public var returnProductNum: Int32?

    public var returnProductProp: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.nonObjectDetectElementsShrink != nil {
            map["NonObjectDetectElements"] = self.nonObjectDetectElementsShrink!
        }
        if self.objectDetectElementsShrink != nil {
            map["ObjectDetectElements"] = self.objectDetectElementsShrink!
        }
        if self.returnBorderPixel != nil {
            map["ReturnBorderPixel"] = self.returnBorderPixel!
        }
        if self.returnCharacter != nil {
            map["ReturnCharacter"] = self.returnCharacter!
        }
        if self.returnCharacterProp != nil {
            map["ReturnCharacterProp"] = self.returnCharacterProp!
        }
        if self.returnProductNum != nil {
            map["ReturnProductNum"] = self.returnProductNum!
        }
        if self.returnProductProp != nil {
            map["ReturnProductProp"] = self.returnProductProp!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["NonObjectDetectElements"] as? String {
            self.nonObjectDetectElementsShrink = value
        }
        if let value = dict["ObjectDetectElements"] as? String {
            self.objectDetectElementsShrink = value
        }
        if let value = dict["ReturnBorderPixel"] as? Int32 {
            self.returnBorderPixel = value
        }
        if let value = dict["ReturnCharacter"] as? Int32 {
            self.returnCharacter = value
        }
        if let value = dict["ReturnCharacterProp"] as? Int32 {
            self.returnCharacterProp = value
        }
        if let value = dict["ReturnProductNum"] as? Int32 {
            self.returnProductNum = value
        }
        if let value = dict["ReturnProductProp"] as? Int32 {
            self.returnProductProp = value
        }
    }
}

public class ImageRecognitionAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageRecognitionAsyncResponseBody.Data?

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
            var model = ImageRecognitionAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageRecognitionAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageRecognitionAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageRecognitionAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageRemovalProRequest : Tea.TeaModel {
    public var async: Bool?

    public var imageUrl: String?

    public var mode: String?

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
        if self.async != nil {
            map["Async"] = self.async!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Async"] as? Bool {
            self.async = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
    }
}

public class ImageRemovalProResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var imageUrl: String?

        public var taskId: String?

        public var usageMap: [String: Any]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Any] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: ImageRemovalProResponseBody.Data?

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
            var model = ImageRemovalProResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageRemovalProResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageRemovalProResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageRemovalProResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageRemovalProAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var imageUrl: String?

    public var mode: String?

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
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
    }
}

public class ImageRemovalProAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageRemovalProAsyncResponseBody.Data?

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
            var model = ImageRemovalProAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageRemovalProAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageRemovalProAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageRemovalProAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageRemoveRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var mask: String?

    public var nonObjectRemoveElements: [Int32]?

    public var objectRemoveElements: [Int32]?

    public var position: String?

    public var userImage: [String]?

    public var userText: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mask != nil {
            map["Mask"] = self.mask!
        }
        if self.nonObjectRemoveElements != nil {
            map["NonObjectRemoveElements"] = self.nonObjectRemoveElements!
        }
        if self.objectRemoveElements != nil {
            map["ObjectRemoveElements"] = self.objectRemoveElements!
        }
        if self.position != nil {
            map["Position"] = self.position!
        }
        if self.userImage != nil {
            map["UserImage"] = self.userImage!
        }
        if self.userText != nil {
            map["UserText"] = self.userText!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Mask"] as? String {
            self.mask = value
        }
        if let value = dict["NonObjectRemoveElements"] as? [Int32] {
            self.nonObjectRemoveElements = value
        }
        if let value = dict["ObjectRemoveElements"] as? [Int32] {
            self.objectRemoveElements = value
        }
        if let value = dict["Position"] as? String {
            self.position = value
        }
        if let value = dict["UserImage"] as? [String] {
            self.userImage = value
        }
        if let value = dict["UserText"] as? [String] {
            self.userText = value
        }
    }
}

public class ImageRemoveShrinkRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var mask: String?

    public var nonObjectRemoveElementsShrink: String?

    public var objectRemoveElementsShrink: String?

    public var position: String?

    public var userImageShrink: String?

    public var userTextShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mask != nil {
            map["Mask"] = self.mask!
        }
        if self.nonObjectRemoveElementsShrink != nil {
            map["NonObjectRemoveElements"] = self.nonObjectRemoveElementsShrink!
        }
        if self.objectRemoveElementsShrink != nil {
            map["ObjectRemoveElements"] = self.objectRemoveElementsShrink!
        }
        if self.position != nil {
            map["Position"] = self.position!
        }
        if self.userImageShrink != nil {
            map["UserImage"] = self.userImageShrink!
        }
        if self.userTextShrink != nil {
            map["UserText"] = self.userTextShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Mask"] as? String {
            self.mask = value
        }
        if let value = dict["NonObjectRemoveElements"] as? String {
            self.nonObjectRemoveElementsShrink = value
        }
        if let value = dict["ObjectRemoveElements"] as? String {
            self.objectRemoveElementsShrink = value
        }
        if let value = dict["Position"] as? String {
            self.position = value
        }
        if let value = dict["UserImage"] as? String {
            self.userImageShrink = value
        }
        if let value = dict["UserText"] as? String {
            self.userTextShrink = value
        }
    }
}

public class ImageRemoveResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var height: Int32?

        public var imageUrl: String?

        public var usageMap: [String: Int64]?

        public var width: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.height != nil {
                map["Height"] = self.height!
            }
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            if self.width != nil {
                map["Width"] = self.width!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Height"] as? Int32 {
                self.height = value
            }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
            if let value = dict["Width"] as? Int32 {
                self.width = value
            }
        }
    }
    public var code: String?

    public var data: ImageRemoveResponseBody.Data?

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
            var model = ImageRemoveResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageRemoveResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageRemoveResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageRemoveResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageRemoveAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var imageUrl: String?

    public var mask: String?

    public var nonObjectRemoveElements: [Int32]?

    public var objectRemoveElements: [Int32]?

    public var position: String?

    public var userImage: [String]?

    public var userText: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mask != nil {
            map["Mask"] = self.mask!
        }
        if self.nonObjectRemoveElements != nil {
            map["NonObjectRemoveElements"] = self.nonObjectRemoveElements!
        }
        if self.objectRemoveElements != nil {
            map["ObjectRemoveElements"] = self.objectRemoveElements!
        }
        if self.position != nil {
            map["Position"] = self.position!
        }
        if self.userImage != nil {
            map["UserImage"] = self.userImage!
        }
        if self.userText != nil {
            map["UserText"] = self.userText!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Mask"] as? String {
            self.mask = value
        }
        if let value = dict["NonObjectRemoveElements"] as? [Int32] {
            self.nonObjectRemoveElements = value
        }
        if let value = dict["ObjectRemoveElements"] as? [Int32] {
            self.objectRemoveElements = value
        }
        if let value = dict["Position"] as? String {
            self.position = value
        }
        if let value = dict["UserImage"] as? [String] {
            self.userImage = value
        }
        if let value = dict["UserText"] as? [String] {
            self.userText = value
        }
    }
}

public class ImageRemoveAsyncShrinkRequest : Tea.TeaModel {
    public var bizId: String?

    public var imageUrl: String?

    public var mask: String?

    public var nonObjectRemoveElementsShrink: String?

    public var objectRemoveElementsShrink: String?

    public var position: String?

    public var userImageShrink: String?

    public var userTextShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mask != nil {
            map["Mask"] = self.mask!
        }
        if self.nonObjectRemoveElementsShrink != nil {
            map["NonObjectRemoveElements"] = self.nonObjectRemoveElementsShrink!
        }
        if self.objectRemoveElementsShrink != nil {
            map["ObjectRemoveElements"] = self.objectRemoveElementsShrink!
        }
        if self.position != nil {
            map["Position"] = self.position!
        }
        if self.userImageShrink != nil {
            map["UserImage"] = self.userImageShrink!
        }
        if self.userTextShrink != nil {
            map["UserText"] = self.userTextShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Mask"] as? String {
            self.mask = value
        }
        if let value = dict["NonObjectRemoveElements"] as? String {
            self.nonObjectRemoveElementsShrink = value
        }
        if let value = dict["ObjectRemoveElements"] as? String {
            self.objectRemoveElementsShrink = value
        }
        if let value = dict["Position"] as? String {
            self.position = value
        }
        if let value = dict["UserImage"] as? String {
            self.userImageShrink = value
        }
        if let value = dict["UserText"] as? String {
            self.userTextShrink = value
        }
    }
}

public class ImageRemoveAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageRemoveAsyncResponseBody.Data?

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
            var model = ImageRemoveAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageRemoveAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageRemoveAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageRemoveAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationGenerativeAsyncRequest : Tea.TeaModel {
    public var domainHint: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.domainHint != nil {
            map["DomainHint"] = self.domainHint!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DomainHint"] as? String {
            self.domainHint = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
    }
}

public class ImageTranslationGenerativeAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageTranslationGenerativeAsyncResponseBody.Data?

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
            var model = ImageTranslationGenerativeAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationGenerativeAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationGenerativeAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationGenerativeAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationPlusRequest : Tea.TeaModel {
    public var domainHint: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public var useImageEditor: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.domainHint != nil {
            map["DomainHint"] = self.domainHint!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.useImageEditor != nil {
            map["UseImageEditor"] = self.useImageEditor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DomainHint"] as? String {
            self.domainHint = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UseImageEditor"] as? Bool {
            self.useImageEditor = value
        }
    }
}

public class ImageTranslationPlusResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class GenFiles : Tea.TeaModel {
            public class ResultList : Tea.TeaModel {
                public var fileUrl: String?

                public var language: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.fileUrl != nil {
                        map["FileUrl"] = self.fileUrl!
                    }
                    if self.language != nil {
                        map["Language"] = self.language!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["FileUrl"] as? String {
                        self.fileUrl = value
                    }
                    if let value = dict["Language"] as? String {
                        self.language = value
                    }
                }
            }
            public var editInfo: String?

            public var resultList: [ImageTranslationPlusResponseBody.Data.GenFiles.ResultList]?

            public var srcImage: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.editInfo != nil {
                    map["EditInfo"] = self.editInfo!
                }
                if self.resultList != nil {
                    var tmp : [Any] = []
                    for k in self.resultList! {
                        tmp.append(k.toMap())
                    }
                    map["ResultList"] = tmp
                }
                if self.srcImage != nil {
                    map["SrcImage"] = self.srcImage!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EditInfo"] as? String {
                    self.editInfo = value
                }
                if let value = dict["ResultList"] as? [Any?] {
                    var tmp : [ImageTranslationPlusResponseBody.Data.GenFiles.ResultList] = []
                    for v in value {
                        if v != nil {
                            var model = ImageTranslationPlusResponseBody.Data.GenFiles.ResultList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.resultList = tmp
                }
                if let value = dict["SrcImage"] as? String {
                    self.srcImage = value
                }
            }
        }
        public class ResultList : Tea.TeaModel {
            public var fileUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fileUrl != nil {
                    map["FileUrl"] = self.fileUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["FileUrl"] as? String {
                    self.fileUrl = value
                }
            }
        }
        public class UsageMap : Tea.TeaModel {
            public var processedImageCount: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.processedImageCount != nil {
                    map["ProcessedImageCount"] = self.processedImageCount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ProcessedImageCount"] as? Int64 {
                    self.processedImageCount = value
                }
            }
        }
        public var genFiles: [ImageTranslationPlusResponseBody.Data.GenFiles]?

        public var resultList: [ImageTranslationPlusResponseBody.Data.ResultList]?

        public var taskId: String?

        public var usageMap: ImageTranslationPlusResponseBody.Data.UsageMap?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.usageMap?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.genFiles != nil {
                var tmp : [Any] = []
                for k in self.genFiles! {
                    tmp.append(k.toMap())
                }
                map["GenFiles"] = tmp
            }
            if self.resultList != nil {
                var tmp : [Any] = []
                for k in self.resultList! {
                    tmp.append(k.toMap())
                }
                map["ResultList"] = tmp
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GenFiles"] as? [Any?] {
                var tmp : [ImageTranslationPlusResponseBody.Data.GenFiles] = []
                for v in value {
                    if v != nil {
                        var model = ImageTranslationPlusResponseBody.Data.GenFiles()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.genFiles = tmp
            }
            if let value = dict["ResultList"] as? [Any?] {
                var tmp : [ImageTranslationPlusResponseBody.Data.ResultList] = []
                for v in value {
                    if v != nil {
                        var model = ImageTranslationPlusResponseBody.Data.ResultList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.resultList = tmp
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Any?] {
                var model = ImageTranslationPlusResponseBody.Data.UsageMap()
                model.fromMap(value)
                self.usageMap = model
            }
        }
    }
    public var code: String?

    public var data: ImageTranslationPlusResponseBody.Data?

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
            var model = ImageTranslationPlusResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationPlusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationPlusResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationPlusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationPlusAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var domainHint: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public var useImageEditor: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.domainHint != nil {
            map["DomainHint"] = self.domainHint!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.useImageEditor != nil {
            map["UseImageEditor"] = self.useImageEditor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["DomainHint"] as? String {
            self.domainHint = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UseImageEditor"] as? Bool {
            self.useImageEditor = value
        }
    }
}

public class ImageTranslationPlusAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageTranslationPlusAsyncResponseBody.Data?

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
            var model = ImageTranslationPlusAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationPlusAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationPlusAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationPlusAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationProRequest : Tea.TeaModel {
    public var async: Bool?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public var useImageEditor: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.async != nil {
            map["Async"] = self.async!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.useImageEditor != nil {
            map["UseImageEditor"] = self.useImageEditor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Async"] as? Bool {
            self.async = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UseImageEditor"] as? Bool {
            self.useImageEditor = value
        }
    }
}

public class ImageTranslationProResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class GenFiles : Tea.TeaModel {
            public class EditInfo : Tea.TeaModel {
                public class GoodsRects : Tea.TeaModel {
                    public var degree: Int32?

                    public var height: Int32?

                    public var left_: Int32?

                    public var top: Int32?

                    public var width: Int32?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.degree != nil {
                            map["Degree"] = self.degree!
                        }
                        if self.height != nil {
                            map["Height"] = self.height!
                        }
                        if self.left_ != nil {
                            map["Left"] = self.left_!
                        }
                        if self.top != nil {
                            map["Top"] = self.top!
                        }
                        if self.width != nil {
                            map["Width"] = self.width!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Degree"] as? Int32 {
                            self.degree = value
                        }
                        if let value = dict["Height"] as? Int32 {
                            self.height = value
                        }
                        if let value = dict["Left"] as? Int32 {
                            self.left_ = value
                        }
                        if let value = dict["Top"] as? Int32 {
                            self.top = value
                        }
                        if let value = dict["Width"] as? Int32 {
                            self.width = value
                        }
                    }
                }
                public class TextAreas : Tea.TeaModel {
                    public class Texts : Tea.TeaModel {
                        public class ImageRect : Tea.TeaModel {
                            public var degree: Int32?

                            public var height: Int32?

                            public var left_: Int32?

                            public var top: Int32?

                            public var width: Int32?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.degree != nil {
                                    map["Degree"] = self.degree!
                                }
                                if self.height != nil {
                                    map["Height"] = self.height!
                                }
                                if self.left_ != nil {
                                    map["Left"] = self.left_!
                                }
                                if self.top != nil {
                                    map["Top"] = self.top!
                                }
                                if self.width != nil {
                                    map["Width"] = self.width!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["Degree"] as? Int32 {
                                    self.degree = value
                                }
                                if let value = dict["Height"] as? Int32 {
                                    self.height = value
                                }
                                if let value = dict["Left"] as? Int32 {
                                    self.left_ = value
                                }
                                if let value = dict["Top"] as? Int32 {
                                    self.top = value
                                }
                                if let value = dict["Width"] as? Int32 {
                                    self.width = value
                                }
                            }
                        }
                        public class TextRect : Tea.TeaModel {
                            public var degree: Int32?

                            public var height: Int32?

                            public var left_: Int32?

                            public var top: Int32?

                            public var width: Int32?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.degree != nil {
                                    map["Degree"] = self.degree!
                                }
                                if self.height != nil {
                                    map["Height"] = self.height!
                                }
                                if self.left_ != nil {
                                    map["Left"] = self.left_!
                                }
                                if self.top != nil {
                                    map["Top"] = self.top!
                                }
                                if self.width != nil {
                                    map["Width"] = self.width!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["Degree"] as? Int32 {
                                    self.degree = value
                                }
                                if let value = dict["Height"] as? Int32 {
                                    self.height = value
                                }
                                if let value = dict["Left"] as? Int32 {
                                    self.left_ = value
                                }
                                if let value = dict["Top"] as? Int32 {
                                    self.top = value
                                }
                                if let value = dict["Width"] as? Int32 {
                                    self.width = value
                                }
                            }
                        }
                        public var color: String?

                        public var fontsize: Int32?

                        public var horizontalLayout: String?

                        public var imageRect: ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts.ImageRect?

                        public var language: String?

                        public var lineCount: Int32?

                        public var textRect: ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts.TextRect?

                        public var valid: Bool?

                        public var value: String?

                        public var verticalLayout: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                            try self.imageRect?.validate()
                            try self.textRect?.validate()
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.color != nil {
                                map["Color"] = self.color!
                            }
                            if self.fontsize != nil {
                                map["Fontsize"] = self.fontsize!
                            }
                            if self.horizontalLayout != nil {
                                map["HorizontalLayout"] = self.horizontalLayout!
                            }
                            if self.imageRect != nil {
                                map["ImageRect"] = self.imageRect?.toMap()
                            }
                            if self.language != nil {
                                map["Language"] = self.language!
                            }
                            if self.lineCount != nil {
                                map["LineCount"] = self.lineCount!
                            }
                            if self.textRect != nil {
                                map["TextRect"] = self.textRect?.toMap()
                            }
                            if self.valid != nil {
                                map["Valid"] = self.valid!
                            }
                            if self.value != nil {
                                map["Value"] = self.value!
                            }
                            if self.verticalLayout != nil {
                                map["VerticalLayout"] = self.verticalLayout!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Color"] as? String {
                                self.color = value
                            }
                            if let value = dict["Fontsize"] as? Int32 {
                                self.fontsize = value
                            }
                            if let value = dict["HorizontalLayout"] as? String {
                                self.horizontalLayout = value
                            }
                            if let value = dict["ImageRect"] as? [String: Any?] {
                                var model = ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts.ImageRect()
                                model.fromMap(value)
                                self.imageRect = model
                            }
                            if let value = dict["Language"] as? String {
                                self.language = value
                            }
                            if let value = dict["LineCount"] as? Int32 {
                                self.lineCount = value
                            }
                            if let value = dict["TextRect"] as? [String: Any?] {
                                var model = ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts.TextRect()
                                model.fromMap(value)
                                self.textRect = model
                            }
                            if let value = dict["Valid"] as? Bool {
                                self.valid = value
                            }
                            if let value = dict["Value"] as? String {
                                self.value = value
                            }
                            if let value = dict["VerticalLayout"] as? String {
                                self.verticalLayout = value
                            }
                        }
                    }
                    public var color: String?

                    public var content: String?

                    public var fontsize: Int32?

                    public var horizontalLayout: String?

                    public var lineCount: Int32?

                    public var texts: [ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts]?

                    public var verticalLayout: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.color != nil {
                            map["Color"] = self.color!
                        }
                        if self.content != nil {
                            map["Content"] = self.content!
                        }
                        if self.fontsize != nil {
                            map["Fontsize"] = self.fontsize!
                        }
                        if self.horizontalLayout != nil {
                            map["HorizontalLayout"] = self.horizontalLayout!
                        }
                        if self.lineCount != nil {
                            map["LineCount"] = self.lineCount!
                        }
                        if self.texts != nil {
                            var tmp : [Any] = []
                            for k in self.texts! {
                                tmp.append(k.toMap())
                            }
                            map["Texts"] = tmp
                        }
                        if self.verticalLayout != nil {
                            map["VerticalLayout"] = self.verticalLayout!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Color"] as? String {
                            self.color = value
                        }
                        if let value = dict["Content"] as? String {
                            self.content = value
                        }
                        if let value = dict["Fontsize"] as? Int32 {
                            self.fontsize = value
                        }
                        if let value = dict["HorizontalLayout"] as? String {
                            self.horizontalLayout = value
                        }
                        if let value = dict["LineCount"] as? Int32 {
                            self.lineCount = value
                        }
                        if let value = dict["Texts"] as? [Any?] {
                            var tmp : [ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts] = []
                            for v in value {
                                if v != nil {
                                    var model = ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas.Texts()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.texts = tmp
                        }
                        if let value = dict["VerticalLayout"] as? String {
                            self.verticalLayout = value
                        }
                    }
                }
                public var font: [String]?

                public var goodsRects: ImageTranslationProResponseBody.Data.GenFiles.EditInfo.GoodsRects?

                public var languages: [String]?

                public var repairedUrl: String?

                public var resultImageIds: [String]?

                public var textAreas: [ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.goodsRects?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.font != nil {
                        map["Font"] = self.font!
                    }
                    if self.goodsRects != nil {
                        map["GoodsRects"] = self.goodsRects?.toMap()
                    }
                    if self.languages != nil {
                        map["Languages"] = self.languages!
                    }
                    if self.repairedUrl != nil {
                        map["RepairedUrl"] = self.repairedUrl!
                    }
                    if self.resultImageIds != nil {
                        map["ResultImageIds"] = self.resultImageIds!
                    }
                    if self.textAreas != nil {
                        var tmp : [Any] = []
                        for k in self.textAreas! {
                            tmp.append(k.toMap())
                        }
                        map["TextAreas"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Font"] as? [String] {
                        self.font = value
                    }
                    if let value = dict["GoodsRects"] as? [String: Any?] {
                        var model = ImageTranslationProResponseBody.Data.GenFiles.EditInfo.GoodsRects()
                        model.fromMap(value)
                        self.goodsRects = model
                    }
                    if let value = dict["Languages"] as? [String] {
                        self.languages = value
                    }
                    if let value = dict["RepairedUrl"] as? String {
                        self.repairedUrl = value
                    }
                    if let value = dict["ResultImageIds"] as? [String] {
                        self.resultImageIds = value
                    }
                    if let value = dict["TextAreas"] as? [Any?] {
                        var tmp : [ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas] = []
                        for v in value {
                            if v != nil {
                                var model = ImageTranslationProResponseBody.Data.GenFiles.EditInfo.TextAreas()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.textAreas = tmp
                    }
                }
            }
            public class ResultList : Tea.TeaModel {
                public var fileUrl: String?

                public var language: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.fileUrl != nil {
                        map["FileUrl"] = self.fileUrl!
                    }
                    if self.language != nil {
                        map["Language"] = self.language!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["FileUrl"] as? String {
                        self.fileUrl = value
                    }
                    if let value = dict["Language"] as? String {
                        self.language = value
                    }
                }
            }
            public var editInfo: ImageTranslationProResponseBody.Data.GenFiles.EditInfo?

            public var resultList: [ImageTranslationProResponseBody.Data.GenFiles.ResultList]?

            public var srcImage: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.editInfo?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.editInfo != nil {
                    map["EditInfo"] = self.editInfo?.toMap()
                }
                if self.resultList != nil {
                    var tmp : [Any] = []
                    for k in self.resultList! {
                        tmp.append(k.toMap())
                    }
                    map["ResultList"] = tmp
                }
                if self.srcImage != nil {
                    map["SrcImage"] = self.srcImage!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EditInfo"] as? [String: Any?] {
                    var model = ImageTranslationProResponseBody.Data.GenFiles.EditInfo()
                    model.fromMap(value)
                    self.editInfo = model
                }
                if let value = dict["ResultList"] as? [Any?] {
                    var tmp : [ImageTranslationProResponseBody.Data.GenFiles.ResultList] = []
                    for v in value {
                        if v != nil {
                            var model = ImageTranslationProResponseBody.Data.GenFiles.ResultList()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.resultList = tmp
                }
                if let value = dict["SrcImage"] as? String {
                    self.srcImage = value
                }
            }
        }
        public class ResultList : Tea.TeaModel {
            public var fileUrl: String?

            public var language: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.fileUrl != nil {
                    map["FileUrl"] = self.fileUrl!
                }
                if self.language != nil {
                    map["Language"] = self.language!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["FileUrl"] as? String {
                    self.fileUrl = value
                }
                if let value = dict["Language"] as? String {
                    self.language = value
                }
            }
        }
        public var genFiles: [ImageTranslationProResponseBody.Data.GenFiles]?

        public var resultList: [ImageTranslationProResponseBody.Data.ResultList]?

        public var taskId: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.genFiles != nil {
                var tmp : [Any] = []
                for k in self.genFiles! {
                    tmp.append(k.toMap())
                }
                map["GenFiles"] = tmp
            }
            if self.resultList != nil {
                var tmp : [Any] = []
                for k in self.resultList! {
                    tmp.append(k.toMap())
                }
                map["ResultList"] = tmp
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GenFiles"] as? [Any?] {
                var tmp : [ImageTranslationProResponseBody.Data.GenFiles] = []
                for v in value {
                    if v != nil {
                        var model = ImageTranslationProResponseBody.Data.GenFiles()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.genFiles = tmp
            }
            if let value = dict["ResultList"] as? [Any?] {
                var tmp : [ImageTranslationProResponseBody.Data.ResultList] = []
                for v in value {
                    if v != nil {
                        var model = ImageTranslationProResponseBody.Data.ResultList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.resultList = tmp
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: ImageTranslationProResponseBody.Data?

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
            var model = ImageTranslationProResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationProResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationProResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationProResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationProAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public var useImageEditor: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.useImageEditor != nil {
            map["UseImageEditor"] = self.useImageEditor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UseImageEditor"] as? Bool {
            self.useImageEditor = value
        }
    }
}

public class ImageTranslationProAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageTranslationProAsyncResponseBody.Data?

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
            var model = ImageTranslationProAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationProAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationProAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationProAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationStandardRequest : Tea.TeaModel {
    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public var useImageEditor: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.useImageEditor != nil {
            map["UseImageEditor"] = self.useImageEditor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UseImageEditor"] as? Bool {
            self.useImageEditor = value
        }
    }
}

public class ImageTranslationStandardResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class EditInfo : Tea.TeaModel {
            public class GoodsRects : Tea.TeaModel {
                public var degree: Int32?

                public var height: Int32?

                public var left_: Int32?

                public var top: Int32?

                public var width: Int32?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.degree != nil {
                        map["Degree"] = self.degree!
                    }
                    if self.height != nil {
                        map["Height"] = self.height!
                    }
                    if self.left_ != nil {
                        map["Left"] = self.left_!
                    }
                    if self.top != nil {
                        map["Top"] = self.top!
                    }
                    if self.width != nil {
                        map["Width"] = self.width!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Degree"] as? Int32 {
                        self.degree = value
                    }
                    if let value = dict["Height"] as? Int32 {
                        self.height = value
                    }
                    if let value = dict["Left"] as? Int32 {
                        self.left_ = value
                    }
                    if let value = dict["Top"] as? Int32 {
                        self.top = value
                    }
                    if let value = dict["Width"] as? Int32 {
                        self.width = value
                    }
                }
            }
            public class TextAreas : Tea.TeaModel {
                public class Texts : Tea.TeaModel {
                    public class ImageRect : Tea.TeaModel {
                        public var degree: Int32?

                        public var height: Int32?

                        public var left_: Int32?

                        public var top: Int32?

                        public var width: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.degree != nil {
                                map["Degree"] = self.degree!
                            }
                            if self.height != nil {
                                map["Height"] = self.height!
                            }
                            if self.left_ != nil {
                                map["Left"] = self.left_!
                            }
                            if self.top != nil {
                                map["Top"] = self.top!
                            }
                            if self.width != nil {
                                map["Width"] = self.width!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Degree"] as? Int32 {
                                self.degree = value
                            }
                            if let value = dict["Height"] as? Int32 {
                                self.height = value
                            }
                            if let value = dict["Left"] as? Int32 {
                                self.left_ = value
                            }
                            if let value = dict["Top"] as? Int32 {
                                self.top = value
                            }
                            if let value = dict["Width"] as? Int32 {
                                self.width = value
                            }
                        }
                    }
                    public class TextRect : Tea.TeaModel {
                        public var degree: Int32?

                        public var height: Int32?

                        public var left_: Int32?

                        public var top: Int32?

                        public var width: Int32?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.degree != nil {
                                map["Degree"] = self.degree!
                            }
                            if self.height != nil {
                                map["Height"] = self.height!
                            }
                            if self.left_ != nil {
                                map["Left"] = self.left_!
                            }
                            if self.top != nil {
                                map["Top"] = self.top!
                            }
                            if self.width != nil {
                                map["Width"] = self.width!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Degree"] as? Int32 {
                                self.degree = value
                            }
                            if let value = dict["Height"] as? Int32 {
                                self.height = value
                            }
                            if let value = dict["Left"] as? Int32 {
                                self.left_ = value
                            }
                            if let value = dict["Top"] as? Int32 {
                                self.top = value
                            }
                            if let value = dict["Width"] as? Int32 {
                                self.width = value
                            }
                        }
                    }
                    public var color: String?

                    public var fontsize: Int32?

                    public var horizontalLayout: String?

                    public var imageRect: ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts.ImageRect?

                    public var language: String?

                    public var lineCount: Int32?

                    public var textRect: ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts.TextRect?

                    public var valid: Bool?

                    public var value: String?

                    public var verticalLayout: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.imageRect?.validate()
                        try self.textRect?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.color != nil {
                            map["Color"] = self.color!
                        }
                        if self.fontsize != nil {
                            map["Fontsize"] = self.fontsize!
                        }
                        if self.horizontalLayout != nil {
                            map["HorizontalLayout"] = self.horizontalLayout!
                        }
                        if self.imageRect != nil {
                            map["ImageRect"] = self.imageRect?.toMap()
                        }
                        if self.language != nil {
                            map["Language"] = self.language!
                        }
                        if self.lineCount != nil {
                            map["LineCount"] = self.lineCount!
                        }
                        if self.textRect != nil {
                            map["TextRect"] = self.textRect?.toMap()
                        }
                        if self.valid != nil {
                            map["Valid"] = self.valid!
                        }
                        if self.value != nil {
                            map["Value"] = self.value!
                        }
                        if self.verticalLayout != nil {
                            map["VerticalLayout"] = self.verticalLayout!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Color"] as? String {
                            self.color = value
                        }
                        if let value = dict["Fontsize"] as? Int32 {
                            self.fontsize = value
                        }
                        if let value = dict["HorizontalLayout"] as? String {
                            self.horizontalLayout = value
                        }
                        if let value = dict["ImageRect"] as? [String: Any?] {
                            var model = ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts.ImageRect()
                            model.fromMap(value)
                            self.imageRect = model
                        }
                        if let value = dict["Language"] as? String {
                            self.language = value
                        }
                        if let value = dict["LineCount"] as? Int32 {
                            self.lineCount = value
                        }
                        if let value = dict["TextRect"] as? [String: Any?] {
                            var model = ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts.TextRect()
                            model.fromMap(value)
                            self.textRect = model
                        }
                        if let value = dict["Valid"] as? Bool {
                            self.valid = value
                        }
                        if let value = dict["Value"] as? String {
                            self.value = value
                        }
                        if let value = dict["VerticalLayout"] as? String {
                            self.verticalLayout = value
                        }
                    }
                }
                public var color: String?

                public var content: String?

                public var fontsize: Int32?

                public var horizontalLayout: String?

                public var lineCount: Int32?

                public var texts: [ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts]?

                public var verticalLayout: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.color != nil {
                        map["Color"] = self.color!
                    }
                    if self.content != nil {
                        map["Content"] = self.content!
                    }
                    if self.fontsize != nil {
                        map["Fontsize"] = self.fontsize!
                    }
                    if self.horizontalLayout != nil {
                        map["HorizontalLayout"] = self.horizontalLayout!
                    }
                    if self.lineCount != nil {
                        map["LineCount"] = self.lineCount!
                    }
                    if self.texts != nil {
                        var tmp : [Any] = []
                        for k in self.texts! {
                            tmp.append(k.toMap())
                        }
                        map["Texts"] = tmp
                    }
                    if self.verticalLayout != nil {
                        map["VerticalLayout"] = self.verticalLayout!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Color"] as? String {
                        self.color = value
                    }
                    if let value = dict["Content"] as? String {
                        self.content = value
                    }
                    if let value = dict["Fontsize"] as? Int32 {
                        self.fontsize = value
                    }
                    if let value = dict["HorizontalLayout"] as? String {
                        self.horizontalLayout = value
                    }
                    if let value = dict["LineCount"] as? Int32 {
                        self.lineCount = value
                    }
                    if let value = dict["Texts"] as? [Any?] {
                        var tmp : [ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts] = []
                        for v in value {
                            if v != nil {
                                var model = ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas.Texts()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.texts = tmp
                    }
                    if let value = dict["VerticalLayout"] as? String {
                        self.verticalLayout = value
                    }
                }
            }
            public var font: [String]?

            public var goodsRects: ImageTranslationStandardResponseBody.Data.EditInfo.GoodsRects?

            public var goodsUrl: String?

            public var languages: [String]?

            public var pictUrl: String?

            public var repairedUrl: String?

            public var repairedUrls: [String]?

            public var resultImageIds: [String]?

            public var resultUrls: [String]?

            public var textAreas: [ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.goodsRects?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.font != nil {
                    map["Font"] = self.font!
                }
                if self.goodsRects != nil {
                    map["GoodsRects"] = self.goodsRects?.toMap()
                }
                if self.goodsUrl != nil {
                    map["GoodsUrl"] = self.goodsUrl!
                }
                if self.languages != nil {
                    map["Languages"] = self.languages!
                }
                if self.pictUrl != nil {
                    map["PictUrl"] = self.pictUrl!
                }
                if self.repairedUrl != nil {
                    map["RepairedUrl"] = self.repairedUrl!
                }
                if self.repairedUrls != nil {
                    map["RepairedUrls"] = self.repairedUrls!
                }
                if self.resultImageIds != nil {
                    map["ResultImageIds"] = self.resultImageIds!
                }
                if self.resultUrls != nil {
                    map["ResultUrls"] = self.resultUrls!
                }
                if self.textAreas != nil {
                    var tmp : [Any] = []
                    for k in self.textAreas! {
                        tmp.append(k.toMap())
                    }
                    map["TextAreas"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Font"] as? [String] {
                    self.font = value
                }
                if let value = dict["GoodsRects"] as? [String: Any?] {
                    var model = ImageTranslationStandardResponseBody.Data.EditInfo.GoodsRects()
                    model.fromMap(value)
                    self.goodsRects = model
                }
                if let value = dict["GoodsUrl"] as? String {
                    self.goodsUrl = value
                }
                if let value = dict["Languages"] as? [String] {
                    self.languages = value
                }
                if let value = dict["PictUrl"] as? String {
                    self.pictUrl = value
                }
                if let value = dict["RepairedUrl"] as? String {
                    self.repairedUrl = value
                }
                if let value = dict["RepairedUrls"] as? [String] {
                    self.repairedUrls = value
                }
                if let value = dict["ResultImageIds"] as? [String] {
                    self.resultImageIds = value
                }
                if let value = dict["ResultUrls"] as? [String] {
                    self.resultUrls = value
                }
                if let value = dict["TextAreas"] as? [Any?] {
                    var tmp : [ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas] = []
                    for v in value {
                        if v != nil {
                            var model = ImageTranslationStandardResponseBody.Data.EditInfo.TextAreas()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.textAreas = tmp
                }
            }
        }
        public var editInfo: ImageTranslationStandardResponseBody.Data.EditInfo?

        public var imageUrl: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.editInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.editInfo != nil {
                map["EditInfo"] = self.editInfo?.toMap()
            }
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EditInfo"] as? [String: Any?] {
                var model = ImageTranslationStandardResponseBody.Data.EditInfo()
                model.fromMap(value)
                self.editInfo = model
            }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: ImageTranslationStandardResponseBody.Data?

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
            var model = ImageTranslationStandardResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationStandardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationStandardResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationStandardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageTranslationStandardAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var sourceLanguage: String?

    public var targetLanguage: String?

    public var translatingBrandInTheProduct: Bool?

    public var useImageEditor: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.useImageEditor != nil {
            map["UseImageEditor"] = self.useImageEditor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UseImageEditor"] as? Bool {
            self.useImageEditor = value
        }
    }
}

public class ImageTranslationStandardAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ImageTranslationStandardAsyncResponseBody.Data?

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
            var model = ImageTranslationStandardAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageTranslationStandardAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageTranslationStandardAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageTranslationStandardAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ImageUpscaleRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var upscaleFactor: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.upscaleFactor != nil {
            map["UpscaleFactor"] = self.upscaleFactor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["UpscaleFactor"] as? Int32 {
            self.upscaleFactor = value
        }
    }
}

public class ImageUpscaleResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public var imageHeight: Int32?

            public var imageUrl: String?

            public var imageWidth: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.imageHeight != nil {
                    map["ImageHeight"] = self.imageHeight!
                }
                if self.imageUrl != nil {
                    map["ImageUrl"] = self.imageUrl!
                }
                if self.imageWidth != nil {
                    map["ImageWidth"] = self.imageWidth!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ImageHeight"] as? Int32 {
                    self.imageHeight = value
                }
                if let value = dict["ImageUrl"] as? String {
                    self.imageUrl = value
                }
                if let value = dict["ImageWidth"] as? Int32 {
                    self.imageWidth = value
                }
            }
        }
        public class UsageMap : Tea.TeaModel {
            public var processedImageCount: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.processedImageCount != nil {
                    map["ProcessedImageCount"] = self.processedImageCount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ProcessedImageCount"] as? Int32 {
                    self.processedImageCount = value
                }
            }
        }
        public var data: ImageUpscaleResponseBody.Data.Data?

        public var errorCode: String?

        public var errorMessage: String?

        public var success: Bool?

        public var taskId: String?

        public var usageMap: ImageUpscaleResponseBody.Data.UsageMap?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.data?.validate()
            try self.usageMap?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.data != nil {
                map["Data"] = self.data?.toMap()
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Data"] as? [String: Any?] {
                var model = ImageUpscaleResponseBody.Data.Data()
                model.fromMap(value)
                self.data = model
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Any?] {
                var model = ImageUpscaleResponseBody.Data.UsageMap()
                model.fromMap(value)
                self.usageMap = model
            }
        }
    }
    public var code: String?

    public var data: ImageUpscaleResponseBody.Data?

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
            var model = ImageUpscaleResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ImageUpscaleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ImageUpscaleResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ImageUpscaleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LanguageDetectRequest : Tea.TeaModel {
    public var scene: String?

    public var sourceText: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.scene != nil {
            map["Scene"] = self.scene!
        }
        if self.sourceText != nil {
            map["SourceText"] = self.sourceText!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Scene"] as? String {
            self.scene = value
        }
        if let value = dict["SourceText"] as? String {
            self.sourceText = value
        }
    }
}

public class LanguageDetectResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var detectedLanguage: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.detectedLanguage != nil {
                map["DetectedLanguage"] = self.detectedLanguage!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DetectedLanguage"] as? String {
                self.detectedLanguage = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: LanguageDetectResponseBody.Data?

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
            var model = LanguageDetectResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class LanguageDetectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LanguageDetectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LanguageDetectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListingImagesGenerationRequest : Tea.TeaModel {
    public var firstImageWhiteBackground: Bool?

    public var imageUrl: [String]?

    public var mode: String?

    public var productDescription: String?

    public var productTitle: String?

    public var ratio: String?

    public var referenceImageUrl: [String]?

    public var requestedImageCount: Int32?

    public var resolution: String?

    public var suiteType: String?

    public var targetLanguage: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.firstImageWhiteBackground != nil {
            map["FirstImageWhiteBackground"] = self.firstImageWhiteBackground!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.productDescription != nil {
            map["ProductDescription"] = self.productDescription!
        }
        if self.productTitle != nil {
            map["ProductTitle"] = self.productTitle!
        }
        if self.ratio != nil {
            map["Ratio"] = self.ratio!
        }
        if self.referenceImageUrl != nil {
            map["ReferenceImageUrl"] = self.referenceImageUrl!
        }
        if self.requestedImageCount != nil {
            map["RequestedImageCount"] = self.requestedImageCount!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.suiteType != nil {
            map["SuiteType"] = self.suiteType!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FirstImageWhiteBackground"] as? Bool {
            self.firstImageWhiteBackground = value
        }
        if let value = dict["ImageUrl"] as? [String] {
            self.imageUrl = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["ProductDescription"] as? String {
            self.productDescription = value
        }
        if let value = dict["ProductTitle"] as? String {
            self.productTitle = value
        }
        if let value = dict["Ratio"] as? String {
            self.ratio = value
        }
        if let value = dict["ReferenceImageUrl"] as? [String] {
            self.referenceImageUrl = value
        }
        if let value = dict["RequestedImageCount"] as? Int32 {
            self.requestedImageCount = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["SuiteType"] as? String {
            self.suiteType = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
    }
}

public class ListingImagesGenerationShrinkRequest : Tea.TeaModel {
    public var firstImageWhiteBackground: Bool?

    public var imageUrlShrink: String?

    public var mode: String?

    public var productDescription: String?

    public var productTitle: String?

    public var ratio: String?

    public var referenceImageUrlShrink: String?

    public var requestedImageCount: Int32?

    public var resolution: String?

    public var suiteType: String?

    public var targetLanguage: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.firstImageWhiteBackground != nil {
            map["FirstImageWhiteBackground"] = self.firstImageWhiteBackground!
        }
        if self.imageUrlShrink != nil {
            map["ImageUrl"] = self.imageUrlShrink!
        }
        if self.mode != nil {
            map["Mode"] = self.mode!
        }
        if self.productDescription != nil {
            map["ProductDescription"] = self.productDescription!
        }
        if self.productTitle != nil {
            map["ProductTitle"] = self.productTitle!
        }
        if self.ratio != nil {
            map["Ratio"] = self.ratio!
        }
        if self.referenceImageUrlShrink != nil {
            map["ReferenceImageUrl"] = self.referenceImageUrlShrink!
        }
        if self.requestedImageCount != nil {
            map["RequestedImageCount"] = self.requestedImageCount!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.suiteType != nil {
            map["SuiteType"] = self.suiteType!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FirstImageWhiteBackground"] as? Bool {
            self.firstImageWhiteBackground = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrlShrink = value
        }
        if let value = dict["Mode"] as? String {
            self.mode = value
        }
        if let value = dict["ProductDescription"] as? String {
            self.productDescription = value
        }
        if let value = dict["ProductTitle"] as? String {
            self.productTitle = value
        }
        if let value = dict["Ratio"] as? String {
            self.ratio = value
        }
        if let value = dict["ReferenceImageUrl"] as? String {
            self.referenceImageUrlShrink = value
        }
        if let value = dict["RequestedImageCount"] as? Int32 {
            self.requestedImageCount = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["SuiteType"] as? String {
            self.suiteType = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
    }
}

public class ListingImagesGenerationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: ListingImagesGenerationResponseBody.Data?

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
            var model = ListingImagesGenerationResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ListingImagesGenerationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListingImagesGenerationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListingImagesGenerationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MaterialInspectionRequest : Tea.TeaModel {
    public var apiId: String?

    public var imageRefer: String?

    public var imageUrl: String?

    public var reqId: String?

    public var rules: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.apiId != nil {
            map["ApiId"] = self.apiId!
        }
        if self.imageRefer != nil {
            map["ImageRefer"] = self.imageRefer!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.reqId != nil {
            map["ReqId"] = self.reqId!
        }
        if self.rules != nil {
            map["Rules"] = self.rules!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApiId"] as? String {
            self.apiId = value
        }
        if let value = dict["ImageRefer"] as? String {
            self.imageRefer = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["ReqId"] as? String {
            self.reqId = value
        }
        if let value = dict["Rules"] as? String {
            self.rules = value
        }
    }
}

public class MaterialInspectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Steps : Tea.TeaModel {
                public var result: String?

                public var stepId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.result != nil {
                        map["Result"] = self.result!
                    }
                    if self.stepId != nil {
                        map["StepId"] = self.stepId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Result"] as? String {
                        self.result = value
                    }
                    if let value = dict["StepId"] as? String {
                        self.stepId = value
                    }
                }
            }
            public var evidence: String?

            public var overallResult: String?

            public var reqId: String?

            public var steps: [MaterialInspectionResponseBody.Data.Result.Steps]?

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
                if self.evidence != nil {
                    map["Evidence"] = self.evidence!
                }
                if self.overallResult != nil {
                    map["OverallResult"] = self.overallResult!
                }
                if self.reqId != nil {
                    map["ReqId"] = self.reqId!
                }
                if self.steps != nil {
                    var tmp : [Any] = []
                    for k in self.steps! {
                        tmp.append(k.toMap())
                    }
                    map["Steps"] = tmp
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Evidence"] as? String {
                    self.evidence = value
                }
                if let value = dict["OverallResult"] as? String {
                    self.overallResult = value
                }
                if let value = dict["ReqId"] as? String {
                    self.reqId = value
                }
                if let value = dict["Steps"] as? [Any?] {
                    var tmp : [MaterialInspectionResponseBody.Data.Result.Steps] = []
                    for v in value {
                        if v != nil {
                            var model = MaterialInspectionResponseBody.Data.Result.Steps()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.steps = tmp
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: MaterialInspectionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = MaterialInspectionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MaterialInspectionResponseBody.Data?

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
            var model = MaterialInspectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MaterialInspectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MaterialInspectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MaterialInspectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MerchandisePlacementDetectionRequest : Tea.TeaModel {
    public var apiId: String?

    public var imageUrl: String?

    public var ragId: String?

    public var rule: String?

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
        if self.apiId != nil {
            map["ApiId"] = self.apiId!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.rule != nil {
            map["Rule"] = self.rule!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApiId"] as? String {
            self.apiId = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["Rule"] as? String {
            self.rule = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class MerchandisePlacementDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public class Top1 : Tea.TeaModel {
                public var score: Double?

                public var skuId: String?

                public var skuName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.score != nil {
                        map["Score"] = self.score!
                    }
                    if self.skuId != nil {
                        map["SkuId"] = self.skuId!
                    }
                    if self.skuName != nil {
                        map["SkuName"] = self.skuName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Score"] as? Double {
                        self.score = value
                    }
                    if let value = dict["SkuId"] as? String {
                        self.skuId = value
                    }
                    if let value = dict["SkuName"] as? String {
                        self.skuName = value
                    }
                }
            }
            public class Topk : Tea.TeaModel {
                public var rank: Int32?

                public var score: Double?

                public var skuId: String?

                public var skuName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.rank != nil {
                        map["Rank"] = self.rank!
                    }
                    if self.score != nil {
                        map["Score"] = self.score!
                    }
                    if self.skuId != nil {
                        map["SkuId"] = self.skuId!
                    }
                    if self.skuName != nil {
                        map["SkuName"] = self.skuName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Rank"] as? Int32 {
                        self.rank = value
                    }
                    if let value = dict["Score"] as? Double {
                        self.score = value
                    }
                    if let value = dict["SkuId"] as? String {
                        self.skuId = value
                    }
                    if let value = dict["SkuName"] as? String {
                        self.skuName = value
                    }
                }
            }
            public var bbox: [Double]?

            public var error: String?

            public var idx: Int32?

            public var top1: MerchandisePlacementDetectionResponseBody.Data.Data.Top1?

            public var topk: [MerchandisePlacementDetectionResponseBody.Data.Data.Topk]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.top1?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bbox != nil {
                    map["Bbox"] = self.bbox!
                }
                if self.error != nil {
                    map["Error"] = self.error!
                }
                if self.idx != nil {
                    map["Idx"] = self.idx!
                }
                if self.top1 != nil {
                    map["Top1"] = self.top1?.toMap()
                }
                if self.topk != nil {
                    var tmp : [Any] = []
                    for k in self.topk! {
                        tmp.append(k.toMap())
                    }
                    map["Topk"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Bbox"] as? [Double] {
                    self.bbox = value
                }
                if let value = dict["Error"] as? String {
                    self.error = value
                }
                if let value = dict["Idx"] as? Int32 {
                    self.idx = value
                }
                if let value = dict["Top1"] as? [String: Any?] {
                    var model = MerchandisePlacementDetectionResponseBody.Data.Data.Top1()
                    model.fromMap(value)
                    self.top1 = model
                }
                if let value = dict["Topk"] as? [Any?] {
                    var tmp : [MerchandisePlacementDetectionResponseBody.Data.Data.Topk] = []
                    for v in value {
                        if v != nil {
                            var model = MerchandisePlacementDetectionResponseBody.Data.Data.Topk()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.topk = tmp
                }
            }
        }
        public var boxCount: Int32?

        public var data: [MerchandisePlacementDetectionResponseBody.Data.Data]?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.boxCount != nil {
                map["BoxCount"] = self.boxCount!
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BoxCount"] as? Int32 {
                self.boxCount = value
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [MerchandisePlacementDetectionResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = MerchandisePlacementDetectionResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MerchandisePlacementDetectionResponseBody.Data?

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
            var model = MerchandisePlacementDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MerchandisePlacementDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MerchandisePlacementDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MerchandisePlacementDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MerchandisePlacementDetectionLiteRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class MerchandisePlacementDetectionLiteResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Grounding : Tea.TeaModel {
                public class Regions : Tea.TeaModel {
                    public var bbox2d: [Int64]?

                    public var label: String?

                    public var text: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bbox2d != nil {
                            map["Bbox_2d"] = self.bbox2d!
                        }
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.text != nil {
                            map["Text"] = self.text!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bbox_2d"] as? [Int64] {
                            self.bbox2d = value
                        }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["Text"] as? String {
                            self.text = value
                        }
                    }
                }
                public var coverage: String?

                public var regions: [MerchandisePlacementDetectionLiteResponseBody.Data.Result.Grounding.Regions]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.coverage != nil {
                        map["Coverage"] = self.coverage!
                    }
                    if self.regions != nil {
                        var tmp : [Any] = []
                        for k in self.regions! {
                            tmp.append(k.toMap())
                        }
                        map["Regions"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Coverage"] as? String {
                        self.coverage = value
                    }
                    if let value = dict["Regions"] as? [Any?] {
                        var tmp : [MerchandisePlacementDetectionLiteResponseBody.Data.Result.Grounding.Regions] = []
                        for v in value {
                            if v != nil {
                                var model = MerchandisePlacementDetectionLiteResponseBody.Data.Result.Grounding.Regions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.regions = tmp
                    }
                }
            }
            public class Products : Tea.TeaModel {
                public class Boxes : Tea.TeaModel {
                    public var bottom: Int64?

                    public var left_: Int64?

                    public var right_: Int64?

                    public var top: Int64?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bottom != nil {
                            map["Bottom"] = self.bottom!
                        }
                        if self.left_ != nil {
                            map["Left"] = self.left_!
                        }
                        if self.right_ != nil {
                            map["Right"] = self.right_!
                        }
                        if self.top != nil {
                            map["Top"] = self.top!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bottom"] as? Int64 {
                            self.bottom = value
                        }
                        if let value = dict["Left"] as? Int64 {
                            self.left_ = value
                        }
                        if let value = dict["Right"] as? Int64 {
                            self.right_ = value
                        }
                        if let value = dict["Top"] as? Int64 {
                            self.top = value
                        }
                    }
                }
                public var boxes: [MerchandisePlacementDetectionLiteResponseBody.Data.Result.Products.Boxes]?

                public var skuId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.boxes != nil {
                        var tmp : [Any] = []
                        for k in self.boxes! {
                            tmp.append(k.toMap())
                        }
                        map["Boxes"] = tmp
                    }
                    if self.skuId != nil {
                        map["SkuId"] = self.skuId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Boxes"] as? [Any?] {
                        var tmp : [MerchandisePlacementDetectionLiteResponseBody.Data.Result.Products.Boxes] = []
                        for v in value {
                            if v != nil {
                                var model = MerchandisePlacementDetectionLiteResponseBody.Data.Result.Products.Boxes()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.boxes = tmp
                    }
                    if let value = dict["SkuId"] as? String {
                        self.skuId = value
                    }
                }
            }
            public var grounding: MerchandisePlacementDetectionLiteResponseBody.Data.Result.Grounding?

            public var products: [MerchandisePlacementDetectionLiteResponseBody.Data.Result.Products]?

            public var skuIds: [String]?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.grounding?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.grounding != nil {
                    map["Grounding"] = self.grounding?.toMap()
                }
                if self.products != nil {
                    var tmp : [Any] = []
                    for k in self.products! {
                        tmp.append(k.toMap())
                    }
                    map["Products"] = tmp
                }
                if self.skuIds != nil {
                    map["SkuIds"] = self.skuIds!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Grounding"] as? [String: Any?] {
                    var model = MerchandisePlacementDetectionLiteResponseBody.Data.Result.Grounding()
                    model.fromMap(value)
                    self.grounding = model
                }
                if let value = dict["Products"] as? [Any?] {
                    var tmp : [MerchandisePlacementDetectionLiteResponseBody.Data.Result.Products] = []
                    for v in value {
                        if v != nil {
                            var model = MerchandisePlacementDetectionLiteResponseBody.Data.Result.Products()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.products = tmp
                }
                if let value = dict["SkuIds"] as? [String] {
                    self.skuIds = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: MerchandisePlacementDetectionLiteResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = MerchandisePlacementDetectionLiteResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MerchandisePlacementDetectionLiteResponseBody.Data?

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
            var model = MerchandisePlacementDetectionLiteResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MerchandisePlacementDetectionLiteResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MerchandisePlacementDetectionLiteResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MerchandisePlacementDetectionLiteResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MerchandisePlacementDetectionProRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var ragId: String?

    public var rule: String?

    public var topK: Int32?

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
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.rule != nil {
            map["Rule"] = self.rule!
        }
        if self.topK != nil {
            map["TopK"] = self.topK!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["Rule"] as? String {
            self.rule = value
        }
        if let value = dict["TopK"] as? Int32 {
            self.topK = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class MerchandisePlacementDetectionProResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public class Top1 : Tea.TeaModel {
                public var score: Double?

                public var skuId: String?

                public var skuName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.score != nil {
                        map["Score"] = self.score!
                    }
                    if self.skuId != nil {
                        map["SkuId"] = self.skuId!
                    }
                    if self.skuName != nil {
                        map["SkuName"] = self.skuName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Score"] as? Double {
                        self.score = value
                    }
                    if let value = dict["SkuId"] as? String {
                        self.skuId = value
                    }
                    if let value = dict["SkuName"] as? String {
                        self.skuName = value
                    }
                }
            }
            public class Topk : Tea.TeaModel {
                public var rank: Int32?

                public var score: Double?

                public var skuId: String?

                public var skuName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.rank != nil {
                        map["Rank"] = self.rank!
                    }
                    if self.score != nil {
                        map["Score"] = self.score!
                    }
                    if self.skuId != nil {
                        map["SkuId"] = self.skuId!
                    }
                    if self.skuName != nil {
                        map["SkuName"] = self.skuName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Rank"] as? Int32 {
                        self.rank = value
                    }
                    if let value = dict["Score"] as? Double {
                        self.score = value
                    }
                    if let value = dict["SkuId"] as? String {
                        self.skuId = value
                    }
                    if let value = dict["SkuName"] as? String {
                        self.skuName = value
                    }
                }
            }
            public var bbox: [Double]?

            public var idx: Int32?

            public var top1: MerchandisePlacementDetectionProResponseBody.Data.Data.Top1?

            public var topk: [MerchandisePlacementDetectionProResponseBody.Data.Data.Topk]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.top1?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bbox != nil {
                    map["Bbox"] = self.bbox!
                }
                if self.idx != nil {
                    map["Idx"] = self.idx!
                }
                if self.top1 != nil {
                    map["Top1"] = self.top1?.toMap()
                }
                if self.topk != nil {
                    var tmp : [Any] = []
                    for k in self.topk! {
                        tmp.append(k.toMap())
                    }
                    map["Topk"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Bbox"] as? [Double] {
                    self.bbox = value
                }
                if let value = dict["Idx"] as? Int32 {
                    self.idx = value
                }
                if let value = dict["Top1"] as? [String: Any?] {
                    var model = MerchandisePlacementDetectionProResponseBody.Data.Data.Top1()
                    model.fromMap(value)
                    self.top1 = model
                }
                if let value = dict["Topk"] as? [Any?] {
                    var tmp : [MerchandisePlacementDetectionProResponseBody.Data.Data.Topk] = []
                    for v in value {
                        if v != nil {
                            var model = MerchandisePlacementDetectionProResponseBody.Data.Data.Topk()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.topk = tmp
                }
            }
        }
        public var boxCount: Int32?

        public var data: [MerchandisePlacementDetectionProResponseBody.Data.Data]?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.boxCount != nil {
                map["BoxCount"] = self.boxCount!
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BoxCount"] as? Int32 {
                self.boxCount = value
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [MerchandisePlacementDetectionProResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = MerchandisePlacementDetectionProResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MerchandisePlacementDetectionProResponseBody.Data?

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
            var model = MerchandisePlacementDetectionProResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MerchandisePlacementDetectionProResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MerchandisePlacementDetectionProResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MerchandisePlacementDetectionProResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MerchandisePriceTagDetectionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class MerchandisePriceTagDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Grounding : Tea.TeaModel {
                public class Regions : Tea.TeaModel {
                    public var bbox2d: [Double]?

                    public var label: String?

                    public var text: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bbox2d != nil {
                            map["Bbox2d"] = self.bbox2d!
                        }
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.text != nil {
                            map["Text"] = self.text!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bbox2d"] as? [Double] {
                            self.bbox2d = value
                        }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["Text"] as? String {
                            self.text = value
                        }
                    }
                }
                public var coverage: String?

                public var regions: [MerchandisePriceTagDetectionResponseBody.Data.Result.Grounding.Regions]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.coverage != nil {
                        map["Coverage"] = self.coverage!
                    }
                    if self.regions != nil {
                        var tmp : [Any] = []
                        for k in self.regions! {
                            tmp.append(k.toMap())
                        }
                        map["Regions"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Coverage"] as? String {
                        self.coverage = value
                    }
                    if let value = dict["Regions"] as? [Any?] {
                        var tmp : [MerchandisePriceTagDetectionResponseBody.Data.Result.Grounding.Regions] = []
                        for v in value {
                            if v != nil {
                                var model = MerchandisePriceTagDetectionResponseBody.Data.Result.Grounding.Regions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.regions = tmp
                    }
                }
            }
            public class PriceTags : Tea.TeaModel {
                public class Location : Tea.TeaModel {
                    public var bottom: String?

                    public var left_: String?

                    public var right_: String?

                    public var top: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bottom != nil {
                            map["Bottom"] = self.bottom!
                        }
                        if self.left_ != nil {
                            map["Left"] = self.left_!
                        }
                        if self.right_ != nil {
                            map["Right"] = self.right_!
                        }
                        if self.top != nil {
                            map["top"] = self.top!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bottom"] as? String {
                            self.bottom = value
                        }
                        if let value = dict["Left"] as? String {
                            self.left_ = value
                        }
                        if let value = dict["Right"] as? String {
                            self.right_ = value
                        }
                        if let value = dict["top"] as? String {
                            self.top = value
                        }
                    }
                }
                public var location: MerchandisePriceTagDetectionResponseBody.Data.Result.PriceTags.Location?

                public var originalPrice: String?

                public var price: String?

                public var skuCode: String?

                public var skuName: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.location?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.location != nil {
                        map["Location"] = self.location?.toMap()
                    }
                    if self.originalPrice != nil {
                        map["OriginalPrice"] = self.originalPrice!
                    }
                    if self.price != nil {
                        map["Price"] = self.price!
                    }
                    if self.skuCode != nil {
                        map["SkuCode"] = self.skuCode!
                    }
                    if self.skuName != nil {
                        map["SkuName"] = self.skuName!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Location"] as? [String: Any?] {
                        var model = MerchandisePriceTagDetectionResponseBody.Data.Result.PriceTags.Location()
                        model.fromMap(value)
                        self.location = model
                    }
                    if let value = dict["OriginalPrice"] as? String {
                        self.originalPrice = value
                    }
                    if let value = dict["Price"] as? String {
                        self.price = value
                    }
                    if let value = dict["SkuCode"] as? String {
                        self.skuCode = value
                    }
                    if let value = dict["SkuName"] as? String {
                        self.skuName = value
                    }
                }
            }
            public var grounding: MerchandisePriceTagDetectionResponseBody.Data.Result.Grounding?

            public var priceTags: [MerchandisePriceTagDetectionResponseBody.Data.Result.PriceTags]?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.grounding?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.grounding != nil {
                    map["Grounding"] = self.grounding?.toMap()
                }
                if self.priceTags != nil {
                    var tmp : [Any] = []
                    for k in self.priceTags! {
                        tmp.append(k.toMap())
                    }
                    map["PriceTags"] = tmp
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Grounding"] as? [String: Any?] {
                    var model = MerchandisePriceTagDetectionResponseBody.Data.Result.Grounding()
                    model.fromMap(value)
                    self.grounding = model
                }
                if let value = dict["PriceTags"] as? [Any?] {
                    var tmp : [MerchandisePriceTagDetectionResponseBody.Data.Result.PriceTags] = []
                    for v in value {
                        if v != nil {
                            var model = MerchandisePriceTagDetectionResponseBody.Data.Result.PriceTags()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.priceTags = tmp
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: MerchandisePriceTagDetectionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = MerchandisePriceTagDetectionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MerchandisePriceTagDetectionResponseBody.Data?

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
            var model = MerchandisePriceTagDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MerchandisePriceTagDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MerchandisePriceTagDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MerchandisePriceTagDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MerchandiseSceneDetectionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class MerchandiseSceneDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Grounding : Tea.TeaModel {
                public class Regions : Tea.TeaModel {
                    public var bbox2d: [Double]?

                    public var label: String?

                    public var text: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bbox2d != nil {
                            map["Bbox_2d"] = self.bbox2d!
                        }
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.text != nil {
                            map["Text"] = self.text!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bbox_2d"] as? [Double] {
                            self.bbox2d = value
                        }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["Text"] as? String {
                            self.text = value
                        }
                    }
                }
                public var coverage: String?

                public var regions: [MerchandiseSceneDetectionResponseBody.Data.Result.Grounding.Regions]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.coverage != nil {
                        map["Coverage"] = self.coverage!
                    }
                    if self.regions != nil {
                        var tmp : [Any] = []
                        for k in self.regions! {
                            tmp.append(k.toMap())
                        }
                        map["Regions"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Coverage"] as? String {
                        self.coverage = value
                    }
                    if let value = dict["Regions"] as? [Any?] {
                        var tmp : [MerchandiseSceneDetectionResponseBody.Data.Result.Grounding.Regions] = []
                        for v in value {
                            if v != nil {
                                var model = MerchandiseSceneDetectionResponseBody.Data.Result.Grounding.Regions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.regions = tmp
                    }
                }
            }
            public class Scenes : Tea.TeaModel {
                public class SceneLocation : Tea.TeaModel {
                    public var x: Double?

                    public var y: Double?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.x != nil {
                            map["X"] = self.x!
                        }
                        if self.y != nil {
                            map["Y"] = self.y!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["X"] as? Double {
                            self.x = value
                        }
                        if let value = dict["Y"] as? Double {
                            self.y = value
                        }
                    }
                }
                public var areaRate: Double?

                public var ownPurity: Double?

                public var plumpness: Double?

                public var sceneActualName: String?

                public var sceneCenter: [Double]?

                public var sceneLocation: [MerchandiseSceneDetectionResponseBody.Data.Result.Scenes.SceneLocation]?

                public var sceneName: String?

                public var shelfDistributionRate: Double?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.areaRate != nil {
                        map["AreaRate"] = self.areaRate!
                    }
                    if self.ownPurity != nil {
                        map["OwnPurity"] = self.ownPurity!
                    }
                    if self.plumpness != nil {
                        map["Plumpness"] = self.plumpness!
                    }
                    if self.sceneActualName != nil {
                        map["SceneActualName"] = self.sceneActualName!
                    }
                    if self.sceneCenter != nil {
                        map["SceneCenter"] = self.sceneCenter!
                    }
                    if self.sceneLocation != nil {
                        var tmp : [Any] = []
                        for k in self.sceneLocation! {
                            tmp.append(k.toMap())
                        }
                        map["SceneLocation"] = tmp
                    }
                    if self.sceneName != nil {
                        map["SceneName"] = self.sceneName!
                    }
                    if self.shelfDistributionRate != nil {
                        map["ShelfDistributionRate"] = self.shelfDistributionRate!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AreaRate"] as? Double {
                        self.areaRate = value
                    }
                    if let value = dict["OwnPurity"] as? Double {
                        self.ownPurity = value
                    }
                    if let value = dict["Plumpness"] as? Double {
                        self.plumpness = value
                    }
                    if let value = dict["SceneActualName"] as? String {
                        self.sceneActualName = value
                    }
                    if let value = dict["SceneCenter"] as? [Double] {
                        self.sceneCenter = value
                    }
                    if let value = dict["SceneLocation"] as? [Any?] {
                        var tmp : [MerchandiseSceneDetectionResponseBody.Data.Result.Scenes.SceneLocation] = []
                        for v in value {
                            if v != nil {
                                var model = MerchandiseSceneDetectionResponseBody.Data.Result.Scenes.SceneLocation()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.sceneLocation = tmp
                    }
                    if let value = dict["SceneName"] as? String {
                        self.sceneName = value
                    }
                    if let value = dict["ShelfDistributionRate"] as? Double {
                        self.shelfDistributionRate = value
                    }
                }
            }
            public var grounding: MerchandiseSceneDetectionResponseBody.Data.Result.Grounding?

            public var scenes: [MerchandiseSceneDetectionResponseBody.Data.Result.Scenes]?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.grounding?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.grounding != nil {
                    map["Grounding"] = self.grounding?.toMap()
                }
                if self.scenes != nil {
                    var tmp : [Any] = []
                    for k in self.scenes! {
                        tmp.append(k.toMap())
                    }
                    map["Scenes"] = tmp
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Grounding"] as? [String: Any?] {
                    var model = MerchandiseSceneDetectionResponseBody.Data.Result.Grounding()
                    model.fromMap(value)
                    self.grounding = model
                }
                if let value = dict["Scenes"] as? [Any?] {
                    var tmp : [MerchandiseSceneDetectionResponseBody.Data.Result.Scenes] = []
                    for v in value {
                        if v != nil {
                            var model = MerchandiseSceneDetectionResponseBody.Data.Result.Scenes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.scenes = tmp
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: MerchandiseSceneDetectionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = MerchandiseSceneDetectionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MerchandiseSceneDetectionResponseBody.Data?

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
            var model = MerchandiseSceneDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MerchandiseSceneDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MerchandiseSceneDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MerchandiseSceneDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MilkPowderCanBottomCodeRephotographyDetectionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class MilkPowderCanBottomCodeRephotographyDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Grounding : Tea.TeaModel {
                public class Regions : Tea.TeaModel {
                    public var bbox2d: [Double]?

                    public var label: String?

                    public var text: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bbox2d != nil {
                            map["Bbox2d"] = self.bbox2d!
                        }
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.text != nil {
                            map["Text"] = self.text!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bbox2d"] as? [Double] {
                            self.bbox2d = value
                        }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["Text"] as? String {
                            self.text = value
                        }
                    }
                }
                public var coverage: String?

                public var regions: [MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result.Grounding.Regions]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.coverage != nil {
                        map["Coverage"] = self.coverage!
                    }
                    if self.regions != nil {
                        var tmp : [Any] = []
                        for k in self.regions! {
                            tmp.append(k.toMap())
                        }
                        map["Regions"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Coverage"] as? String {
                        self.coverage = value
                    }
                    if let value = dict["Regions"] as? [Any?] {
                        var tmp : [MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result.Grounding.Regions] = []
                        for v in value {
                            if v != nil {
                                var model = MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result.Grounding.Regions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.regions = tmp
                    }
                }
            }
            public var grounding: MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result.Grounding?

            public var isFake: Bool?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.grounding?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.grounding != nil {
                    map["Grounding"] = self.grounding?.toMap()
                }
                if self.isFake != nil {
                    map["IsFake"] = self.isFake!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Grounding"] as? [String: Any?] {
                    var model = MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result.Grounding()
                    model.fromMap(value)
                    self.grounding = model
                }
                if let value = dict["IsFake"] as? Bool {
                    self.isFake = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data?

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
            var model = MilkPowderCanBottomCodeRephotographyDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MilkPowderCanBottomCodeRephotographyDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MilkPowderCanBottomCodeRephotographyDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MilkPowderCanBottomCodeRephotographyDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class MilkPowderCartonCodeRephotographyDetectionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class MilkPowderCartonCodeRephotographyDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Grounding : Tea.TeaModel {
                public class Regions : Tea.TeaModel {
                    public var bbox2d: [Double]?

                    public var label: String?

                    public var text: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bbox2d != nil {
                            map["Bbox2d"] = self.bbox2d!
                        }
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.text != nil {
                            map["Text"] = self.text!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bbox2d"] as? [Double] {
                            self.bbox2d = value
                        }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["Text"] as? String {
                            self.text = value
                        }
                    }
                }
                public var coverage: String?

                public var regions: [MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result.Grounding.Regions]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.coverage != nil {
                        map["Coverage"] = self.coverage!
                    }
                    if self.regions != nil {
                        var tmp : [Any] = []
                        for k in self.regions! {
                            tmp.append(k.toMap())
                        }
                        map["Regions"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Coverage"] as? String {
                        self.coverage = value
                    }
                    if let value = dict["Regions"] as? [Any?] {
                        var tmp : [MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result.Grounding.Regions] = []
                        for v in value {
                            if v != nil {
                                var model = MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result.Grounding.Regions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.regions = tmp
                    }
                }
            }
            public var grounding: MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result.Grounding?

            public var isFake: Bool?

            public var isSuspect: Bool?

            public var photoStatus: Int32?

            public var score: Double?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.grounding?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.grounding != nil {
                    map["Grounding"] = self.grounding?.toMap()
                }
                if self.isFake != nil {
                    map["IsFake"] = self.isFake!
                }
                if self.isSuspect != nil {
                    map["IsSuspect"] = self.isSuspect!
                }
                if self.photoStatus != nil {
                    map["PhotoStatus"] = self.photoStatus!
                }
                if self.score != nil {
                    map["Score"] = self.score!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Grounding"] as? [String: Any?] {
                    var model = MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result.Grounding()
                    model.fromMap(value)
                    self.grounding = model
                }
                if let value = dict["IsFake"] as? Bool {
                    self.isFake = value
                }
                if let value = dict["IsSuspect"] as? Bool {
                    self.isSuspect = value
                }
                if let value = dict["PhotoStatus"] as? Int32 {
                    self.photoStatus = value
                }
                if let value = dict["Score"] as? Double {
                    self.score = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var result: MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = MilkPowderCartonCodeRephotographyDetectionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: MilkPowderCartonCodeRephotographyDetectionResponseBody.Data?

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
            var model = MilkPowderCartonCodeRephotographyDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class MilkPowderCartonCodeRephotographyDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: MilkPowderCartonCodeRephotographyDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = MilkPowderCartonCodeRephotographyDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PackageWeightSizeCheckRequest : Tea.TeaModel {
    public var annotatedImageUrl: String?

    public var rawImageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.annotatedImageUrl != nil {
            map["AnnotatedImageUrl"] = self.annotatedImageUrl!
        }
        if self.rawImageUrl != nil {
            map["RawImageUrl"] = self.rawImageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AnnotatedImageUrl"] as? String {
            self.annotatedImageUrl = value
        }
        if let value = dict["RawImageUrl"] as? String {
            self.rawImageUrl = value
        }
    }
}

public class PackageWeightSizeCheckResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: PackageWeightSizeCheckResponseBody.Data?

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
            var model = PackageWeightSizeCheckResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class PackageWeightSizeCheckResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PackageWeightSizeCheckResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PackageWeightSizeCheckResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PetHealthAnalysisRequest : Tea.TeaModel {
    public var imageUrl: [String]?

    public var systemPrompt: String?

    public var userPrompt: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.systemPrompt != nil {
            map["SystemPrompt"] = self.systemPrompt!
        }
        if self.userPrompt != nil {
            map["UserPrompt"] = self.userPrompt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? [String] {
            self.imageUrl = value
        }
        if let value = dict["SystemPrompt"] as? String {
            self.systemPrompt = value
        }
        if let value = dict["UserPrompt"] as? String {
            self.userPrompt = value
        }
    }
}

public class PetHealthAnalysisShrinkRequest : Tea.TeaModel {
    public var imageUrlShrink: String?

    public var systemPrompt: String?

    public var userPrompt: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrlShrink != nil {
            map["ImageUrl"] = self.imageUrlShrink!
        }
        if self.systemPrompt != nil {
            map["SystemPrompt"] = self.systemPrompt!
        }
        if self.userPrompt != nil {
            map["UserPrompt"] = self.userPrompt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrlShrink = value
        }
        if let value = dict["SystemPrompt"] as? String {
            self.systemPrompt = value
        }
        if let value = dict["UserPrompt"] as? String {
            self.userPrompt = value
        }
    }
}

public class PetHealthAnalysisResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: PetHealthAnalysisResponseBody.Data?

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
            var model = PetHealthAnalysisResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class PetHealthAnalysisResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PetHealthAnalysisResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PetHealthAnalysisResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class PrepaidTextTranslateRequest : Tea.TeaModel {
    public var bizName: String?

    public var formatType: String?

    public var glossary: String?

    public var sourceLanguage: String?

    public var sourceTextList: [String]?

    public var targetLanguage: String?

    public var translateScene: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizName != nil {
            map["BizName"] = self.bizName!
        }
        if self.formatType != nil {
            map["FormatType"] = self.formatType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceTextList != nil {
            map["SourceTextList"] = self.sourceTextList!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translateScene != nil {
            map["TranslateScene"] = self.translateScene!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizName"] as? String {
            self.bizName = value
        }
        if let value = dict["FormatType"] as? String {
            self.formatType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceTextList"] as? [String] {
            self.sourceTextList = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslateScene"] as? String {
            self.translateScene = value
        }
    }
}

public class PrepaidTextTranslateShrinkRequest : Tea.TeaModel {
    public var bizName: String?

    public var formatType: String?

    public var glossary: String?

    public var sourceLanguage: String?

    public var sourceTextListShrink: String?

    public var targetLanguage: String?

    public var translateScene: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizName != nil {
            map["BizName"] = self.bizName!
        }
        if self.formatType != nil {
            map["FormatType"] = self.formatType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceTextListShrink != nil {
            map["SourceTextList"] = self.sourceTextListShrink!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translateScene != nil {
            map["TranslateScene"] = self.translateScene!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizName"] as? String {
            self.bizName = value
        }
        if let value = dict["FormatType"] as? String {
            self.formatType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceTextList"] as? String {
            self.sourceTextListShrink = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslateScene"] as? String {
            self.translateScene = value
        }
    }
}

public class PrepaidTextTranslateResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Translations : Tea.TeaModel {
            public var characters: Int64?

            public var detectedLanguage: String?

            public var translatedText: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.characters != nil {
                    map["Characters"] = self.characters!
                }
                if self.detectedLanguage != nil {
                    map["DetectedLanguage"] = self.detectedLanguage!
                }
                if self.translatedText != nil {
                    map["TranslatedText"] = self.translatedText!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Characters"] as? Int64 {
                    self.characters = value
                }
                if let value = dict["DetectedLanguage"] as? String {
                    self.detectedLanguage = value
                }
                if let value = dict["TranslatedText"] as? String {
                    self.translatedText = value
                }
            }
        }
        public var translations: [PrepaidTextTranslateResponseBody.Data.Translations]?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.translations != nil {
                var tmp : [Any] = []
                for k in self.translations! {
                    tmp.append(k.toMap())
                }
                map["Translations"] = tmp
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Translations"] as? [Any?] {
                var tmp : [PrepaidTextTranslateResponseBody.Data.Translations] = []
                for v in value {
                    if v != nil {
                        var model = PrepaidTextTranslateResponseBody.Data.Translations()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.translations = tmp
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: PrepaidTextTranslateResponseBody.Data?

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
            var model = PrepaidTextTranslateResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class PrepaidTextTranslateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: PrepaidTextTranslateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = PrepaidTextTranslateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ProductHotspotDetectionRequest : Tea.TeaModel {
    public var referenceImageUrls: [String]?

    public var reqId: String?

    public var targetImageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.referenceImageUrls != nil {
            map["ReferenceImageUrls"] = self.referenceImageUrls!
        }
        if self.reqId != nil {
            map["ReqId"] = self.reqId!
        }
        if self.targetImageUrl != nil {
            map["TargetImageUrl"] = self.targetImageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ReferenceImageUrls"] as? [String] {
            self.referenceImageUrls = value
        }
        if let value = dict["ReqId"] as? String {
            self.reqId = value
        }
        if let value = dict["TargetImageUrl"] as? String {
            self.targetImageUrl = value
        }
    }
}

public class ProductHotspotDetectionShrinkRequest : Tea.TeaModel {
    public var referenceImageUrlsShrink: String?

    public var reqId: String?

    public var targetImageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.referenceImageUrlsShrink != nil {
            map["ReferenceImageUrls"] = self.referenceImageUrlsShrink!
        }
        if self.reqId != nil {
            map["ReqId"] = self.reqId!
        }
        if self.targetImageUrl != nil {
            map["TargetImageUrl"] = self.targetImageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ReferenceImageUrls"] as? String {
            self.referenceImageUrlsShrink = value
        }
        if let value = dict["ReqId"] as? String {
            self.reqId = value
        }
        if let value = dict["TargetImageUrl"] as? String {
            self.targetImageUrl = value
        }
    }
}

public class ProductHotspotDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Products : Tea.TeaModel {
            public class Boxes : Tea.TeaModel {
                public var bottom: Double?

                public var left_: Double?

                public var right_: Double?

                public var top: Double?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.bottom != nil {
                        map["Bottom"] = self.bottom!
                    }
                    if self.left_ != nil {
                        map["Left"] = self.left_!
                    }
                    if self.right_ != nil {
                        map["Right"] = self.right_!
                    }
                    if self.top != nil {
                        map["Top"] = self.top!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Bottom"] as? Double {
                        self.bottom = value
                    }
                    if let value = dict["Left"] as? Double {
                        self.left_ = value
                    }
                    if let value = dict["Right"] as? Double {
                        self.right_ = value
                    }
                    if let value = dict["Top"] as? Double {
                        self.top = value
                    }
                }
            }
            public var boxes: [ProductHotspotDetectionResponseBody.Data.Products.Boxes]?

            public var label: String?

            public var productId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.boxes != nil {
                    var tmp : [Any] = []
                    for k in self.boxes! {
                        tmp.append(k.toMap())
                    }
                    map["Boxes"] = tmp
                }
                if self.label != nil {
                    map["Label"] = self.label!
                }
                if self.productId != nil {
                    map["ProductId"] = self.productId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Boxes"] as? [Any?] {
                    var tmp : [ProductHotspotDetectionResponseBody.Data.Products.Boxes] = []
                    for v in value {
                        if v != nil {
                            var model = ProductHotspotDetectionResponseBody.Data.Products.Boxes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.boxes = tmp
                }
                if let value = dict["Label"] as? String {
                    self.label = value
                }
                if let value = dict["ProductId"] as? String {
                    self.productId = value
                }
            }
        }
        public var products: [ProductHotspotDetectionResponseBody.Data.Products]?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.products != nil {
                var tmp : [Any] = []
                for k in self.products! {
                    tmp.append(k.toMap())
                }
                map["Products"] = tmp
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Products"] as? [Any?] {
                var tmp : [ProductHotspotDetectionResponseBody.Data.Products] = []
                for v in value {
                    if v != nil {
                        var model = ProductHotspotDetectionResponseBody.Data.Products()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.products = tmp
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: ProductHotspotDetectionResponseBody.Data?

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
            var model = ProductHotspotDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ProductHotspotDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ProductHotspotDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ProductHotspotDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ProductVideoGenerationRequest : Tea.TeaModel {
    public var aspectRatio: String?

    public var audioMode: String?

    public var duration: Int64?

    public var model: String?

    public var productImages: [String]?

    public var productTitle: String?

    public var resolution: String?

    public var script: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aspectRatio != nil {
            map["aspect_ratio"] = self.aspectRatio!
        }
        if self.audioMode != nil {
            map["audio_mode"] = self.audioMode!
        }
        if self.duration != nil {
            map["duration"] = self.duration!
        }
        if self.model != nil {
            map["model"] = self.model!
        }
        if self.productImages != nil {
            map["product_images"] = self.productImages!
        }
        if self.productTitle != nil {
            map["product_title"] = self.productTitle!
        }
        if self.resolution != nil {
            map["resolution"] = self.resolution!
        }
        if self.script != nil {
            map["script"] = self.script!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["aspect_ratio"] as? String {
            self.aspectRatio = value
        }
        if let value = dict["audio_mode"] as? String {
            self.audioMode = value
        }
        if let value = dict["duration"] as? Int64 {
            self.duration = value
        }
        if let value = dict["model"] as? String {
            self.model = value
        }
        if let value = dict["product_images"] as? [String] {
            self.productImages = value
        }
        if let value = dict["product_title"] as? String {
            self.productTitle = value
        }
        if let value = dict["resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["script"] as? String {
            self.script = value
        }
    }
}

public class ProductVideoGenerationShrinkRequest : Tea.TeaModel {
    public var aspectRatio: String?

    public var audioMode: String?

    public var duration: Int64?

    public var model: String?

    public var productImagesShrink: String?

    public var productTitle: String?

    public var resolution: String?

    public var script: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aspectRatio != nil {
            map["aspect_ratio"] = self.aspectRatio!
        }
        if self.audioMode != nil {
            map["audio_mode"] = self.audioMode!
        }
        if self.duration != nil {
            map["duration"] = self.duration!
        }
        if self.model != nil {
            map["model"] = self.model!
        }
        if self.productImagesShrink != nil {
            map["product_images"] = self.productImagesShrink!
        }
        if self.productTitle != nil {
            map["product_title"] = self.productTitle!
        }
        if self.resolution != nil {
            map["resolution"] = self.resolution!
        }
        if self.script != nil {
            map["script"] = self.script!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["aspect_ratio"] as? String {
            self.aspectRatio = value
        }
        if let value = dict["audio_mode"] as? String {
            self.audioMode = value
        }
        if let value = dict["duration"] as? Int64 {
            self.duration = value
        }
        if let value = dict["model"] as? String {
            self.model = value
        }
        if let value = dict["product_images"] as? String {
            self.productImagesShrink = value
        }
        if let value = dict["product_title"] as? String {
            self.productTitle = value
        }
        if let value = dict["resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["script"] as? String {
            self.script = value
        }
    }
}

public class ProductVideoGenerationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var route: String?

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
            if self.route != nil {
                map["route"] = self.route!
            }
            if self.status != nil {
                map["status"] = self.status!
            }
            if self.taskId != nil {
                map["task_id"] = self.taskId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["route"] as? String {
                self.route = value
            }
            if let value = dict["status"] as? String {
                self.status = value
            }
            if let value = dict["task_id"] as? String {
                self.taskId = value
            }
        }
    }
    public var code: String?

    public var data: ProductVideoGenerationResponseBody.Data?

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
            var model = ProductVideoGenerationResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class ProductVideoGenerationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ProductVideoGenerationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ProductVideoGenerationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryAsyncTaskResultRequest : Tea.TeaModel {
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

public class QueryAsyncTaskResultResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var bizId: String?

        public var result: String?

        public var status: String?

        public var taskId: String?

        public var usageMap: [String: Any]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bizId != nil {
                map["BizId"] = self.bizId!
            }
            if self.result != nil {
                map["Result"] = self.result!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BizId"] as? String {
                self.bizId = value
            }
            if let value = dict["Result"] as? String {
                self.result = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Any] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: QueryAsyncTaskResultResponseBody.Data?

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
            var model = QueryAsyncTaskResultResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class QueryAsyncTaskResultResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryAsyncTaskResultResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryAsyncTaskResultResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class QueryDisplayKnowledgeRequest : Tea.TeaModel {
    public var pageNum: Int32?

    public var pageSize: Int32?

    public var ragId: String?

    public var skuId: String?

    public var skuName: String?

    public var statuses: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.skuId != nil {
            map["SkuId"] = self.skuId!
        }
        if self.skuName != nil {
            map["SkuName"] = self.skuName!
        }
        if self.statuses != nil {
            map["Statuses"] = self.statuses!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["SkuId"] as? String {
            self.skuId = value
        }
        if let value = dict["SkuName"] as? String {
            self.skuName = value
        }
        if let value = dict["Statuses"] as? [String] {
            self.statuses = value
        }
    }
}

public class QueryDisplayKnowledgeShrinkRequest : Tea.TeaModel {
    public var pageNum: Int32?

    public var pageSize: Int32?

    public var ragId: String?

    public var skuId: String?

    public var skuName: String?

    public var statusesShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.skuId != nil {
            map["SkuId"] = self.skuId!
        }
        if self.skuName != nil {
            map["SkuName"] = self.skuName!
        }
        if self.statusesShrink != nil {
            map["Statuses"] = self.statusesShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["SkuId"] as? String {
            self.skuId = value
        }
        if let value = dict["SkuName"] as? String {
            self.skuName = value
        }
        if let value = dict["Statuses"] as? String {
            self.statusesShrink = value
        }
    }
}

public class QueryDisplayKnowledgeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Records : Tea.TeaModel {
            public var failureMessage: String?

            public var failureReason: String?

            public var gmtModified: String?

            public var imageUrl: String?

            public var imageUrlExpireTime: String?

            public var recordId: Int64?

            public var skuId: String?

            public var skuName: String?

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
                if self.failureMessage != nil {
                    map["FailureMessage"] = self.failureMessage!
                }
                if self.failureReason != nil {
                    map["FailureReason"] = self.failureReason!
                }
                if self.gmtModified != nil {
                    map["GmtModified"] = self.gmtModified!
                }
                if self.imageUrl != nil {
                    map["ImageUrl"] = self.imageUrl!
                }
                if self.imageUrlExpireTime != nil {
                    map["ImageUrlExpireTime"] = self.imageUrlExpireTime!
                }
                if self.recordId != nil {
                    map["RecordId"] = self.recordId!
                }
                if self.skuId != nil {
                    map["SkuId"] = self.skuId!
                }
                if self.skuName != nil {
                    map["SkuName"] = self.skuName!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["FailureMessage"] as? String {
                    self.failureMessage = value
                }
                if let value = dict["FailureReason"] as? String {
                    self.failureReason = value
                }
                if let value = dict["GmtModified"] as? String {
                    self.gmtModified = value
                }
                if let value = dict["ImageUrl"] as? String {
                    self.imageUrl = value
                }
                if let value = dict["ImageUrlExpireTime"] as? String {
                    self.imageUrlExpireTime = value
                }
                if let value = dict["RecordId"] as? Int64 {
                    self.recordId = value
                }
                if let value = dict["SkuId"] as? String {
                    self.skuId = value
                }
                if let value = dict["SkuName"] as? String {
                    self.skuName = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var errorCode: String?

        public var errorMessage: String?

        public var knowledgeBaseStatus: String?

        public var pageNum: Int32?

        public var pageSize: Int32?

        public var ragId: String?

        public var records: [QueryDisplayKnowledgeResponseBody.Data.Records]?

        public var success: Bool?

        public var taskId: String?

        public var total: Int32?

        public var totalPage: Int32?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.knowledgeBaseStatus != nil {
                map["KnowledgeBaseStatus"] = self.knowledgeBaseStatus!
            }
            if self.pageNum != nil {
                map["PageNum"] = self.pageNum!
            }
            if self.pageSize != nil {
                map["PageSize"] = self.pageSize!
            }
            if self.ragId != nil {
                map["RagId"] = self.ragId!
            }
            if self.records != nil {
                var tmp : [Any] = []
                for k in self.records! {
                    tmp.append(k.toMap())
                }
                map["Records"] = tmp
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            if self.totalPage != nil {
                map["TotalPage"] = self.totalPage!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["KnowledgeBaseStatus"] as? String {
                self.knowledgeBaseStatus = value
            }
            if let value = dict["PageNum"] as? Int32 {
                self.pageNum = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["RagId"] as? String {
                self.ragId = value
            }
            if let value = dict["Records"] as? [Any?] {
                var tmp : [QueryDisplayKnowledgeResponseBody.Data.Records] = []
                for v in value {
                    if v != nil {
                        var model = QueryDisplayKnowledgeResponseBody.Data.Records()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.records = tmp
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
            if let value = dict["TotalPage"] as? Int32 {
                self.totalPage = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: QueryDisplayKnowledgeResponseBody.Data?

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
            var model = QueryDisplayKnowledgeResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class QueryDisplayKnowledgeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: QueryDisplayKnowledgeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = QueryDisplayKnowledgeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RealtimeSpeechTranslationRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class RealtimeSpeechTranslationResponseBody : Tea.TeaModel {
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

public class RealtimeSpeechTranslationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RealtimeSpeechTranslationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = RealtimeSpeechTranslationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SizeChartDetectRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var threshold: Double?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.threshold != nil {
            map["Threshold"] = self.threshold!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["Threshold"] as? Double {
            self.threshold = value
        }
    }
}

public class SizeChartDetectResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var isSizeChart: Bool?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.isSizeChart != nil {
                map["IsSizeChart"] = self.isSizeChart!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["IsSizeChart"] as? Bool {
                self.isSizeChart = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: SizeChartDetectResponseBody.Data?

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
            var model = SizeChartDetectResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class SizeChartDetectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SizeChartDetectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SizeChartDetectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SizeChartExtractRequest : Tea.TeaModel {
    public var columnNameList: [String]?

    public var imageUrl: String?

    public var languageModel: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.columnNameList != nil {
            map["ColumnNameList"] = self.columnNameList!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.languageModel != nil {
            map["LanguageModel"] = self.languageModel!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ColumnNameList"] as? [String] {
            self.columnNameList = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["LanguageModel"] as? String {
            self.languageModel = value
        }
    }
}

public class SizeChartExtractShrinkRequest : Tea.TeaModel {
    public var columnNameListShrink: String?

    public var imageUrl: String?

    public var languageModel: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.columnNameListShrink != nil {
            map["ColumnNameList"] = self.columnNameListShrink!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.languageModel != nil {
            map["LanguageModel"] = self.languageModel!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ColumnNameList"] as? String {
            self.columnNameListShrink = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["LanguageModel"] as? String {
            self.languageModel = value
        }
    }
}

public class SizeChartExtractResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: SizeChartExtractResponseBody.Data?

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
            var model = SizeChartExtractResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class SizeChartExtractResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SizeChartExtractResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SizeChartExtractResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SizeChartExtractAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var columnNameList: [String]?

    public var imageUrl: String?

    public var languageModel: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.columnNameList != nil {
            map["ColumnNameList"] = self.columnNameList!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.languageModel != nil {
            map["LanguageModel"] = self.languageModel!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ColumnNameList"] as? [String] {
            self.columnNameList = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["LanguageModel"] as? String {
            self.languageModel = value
        }
    }
}

public class SizeChartExtractAsyncShrinkRequest : Tea.TeaModel {
    public var bizId: String?

    public var columnNameListShrink: String?

    public var imageUrl: String?

    public var languageModel: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.columnNameListShrink != nil {
            map["ColumnNameList"] = self.columnNameListShrink!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.languageModel != nil {
            map["LanguageModel"] = self.languageModel!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["ColumnNameList"] as? String {
            self.columnNameListShrink = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["LanguageModel"] as? String {
            self.languageModel = value
        }
    }
}

public class SizeChartExtractAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: SizeChartExtractAsyncResponseBody.Data?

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
            var model = SizeChartExtractAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class SizeChartExtractAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SizeChartExtractAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SizeChartExtractAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StorefrontSceneRecognitionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
    }
}

public class StorefrontSceneRecognitionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public class Details : Tea.TeaModel {
                public var clazz: String?

                public var confidence: Double?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.clazz != nil {
                        map["Clazz"] = self.clazz!
                    }
                    if self.confidence != nil {
                        map["Confidence"] = self.confidence!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Clazz"] as? String {
                        self.clazz = value
                    }
                    if let value = dict["Confidence"] as? Double {
                        self.confidence = value
                    }
                }
            }
            public class Grounding : Tea.TeaModel {
                public class Regions : Tea.TeaModel {
                    public var bbox2d: [Double]?

                    public var label: String?

                    public var text: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.bbox2d != nil {
                            map["Bbox2d"] = self.bbox2d!
                        }
                        if self.label != nil {
                            map["Label"] = self.label!
                        }
                        if self.text != nil {
                            map["Text"] = self.text!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Bbox2d"] as? [Double] {
                            self.bbox2d = value
                        }
                        if let value = dict["Label"] as? String {
                            self.label = value
                        }
                        if let value = dict["Text"] as? String {
                            self.text = value
                        }
                    }
                }
                public var coverage: String?

                public var regions: [StorefrontSceneRecognitionResponseBody.Data.Result.Grounding.Regions]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.coverage != nil {
                        map["Coverage"] = self.coverage!
                    }
                    if self.regions != nil {
                        var tmp : [Any] = []
                        for k in self.regions! {
                            tmp.append(k.toMap())
                        }
                        map["Regions"] = tmp
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Coverage"] as? String {
                        self.coverage = value
                    }
                    if let value = dict["Regions"] as? [Any?] {
                        var tmp : [StorefrontSceneRecognitionResponseBody.Data.Result.Grounding.Regions] = []
                        for v in value {
                            if v != nil {
                                var model = StorefrontSceneRecognitionResponseBody.Data.Result.Grounding.Regions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.regions = tmp
                    }
                }
            }
            public var details: [StorefrontSceneRecognitionResponseBody.Data.Result.Details]?

            public var grounding: StorefrontSceneRecognitionResponseBody.Data.Result.Grounding?

            public var scenes: [String]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.grounding?.validate()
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
                if self.grounding != nil {
                    map["Grounding"] = self.grounding?.toMap()
                }
                if self.scenes != nil {
                    map["Scenes"] = self.scenes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Details"] as? [Any?] {
                    var tmp : [StorefrontSceneRecognitionResponseBody.Data.Result.Details] = []
                    for v in value {
                        if v != nil {
                            var model = StorefrontSceneRecognitionResponseBody.Data.Result.Details()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.details = tmp
                }
                if let value = dict["Grounding"] as? [String: Any?] {
                    var model = StorefrontSceneRecognitionResponseBody.Data.Result.Grounding()
                    model.fromMap(value)
                    self.grounding = model
                }
                if let value = dict["Scenes"] as? [String] {
                    self.scenes = value
                }
            }
        }
        public var result: StorefrontSceneRecognitionResponseBody.Data.Result?

        public var usageMap: [String: Int64]?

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
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? [String: Any?] {
                var model = StorefrontSceneRecognitionResponseBody.Data.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: StorefrontSceneRecognitionResponseBody.Data?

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
            var model = StorefrontSceneRecognitionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class StorefrontSceneRecognitionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StorefrontSceneRecognitionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StorefrontSceneRecognitionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitProductMatchRequest : Tea.TeaModel {
    public var brandName: String?

    public var category: String?

    public var imageUrl: String?

    public var itemId: String?

    public var productUrl: String?

    public var shopName: String?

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
        if self.brandName != nil {
            map["BrandName"] = self.brandName!
        }
        if self.category != nil {
            map["Category"] = self.category!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.itemId != nil {
            map["ItemId"] = self.itemId!
        }
        if self.productUrl != nil {
            map["ProductUrl"] = self.productUrl!
        }
        if self.shopName != nil {
            map["ShopName"] = self.shopName!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BrandName"] as? String {
            self.brandName = value
        }
        if let value = dict["Category"] as? String {
            self.category = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["ItemId"] as? String {
            self.itemId = value
        }
        if let value = dict["ProductUrl"] as? String {
            self.productUrl = value
        }
        if let value = dict["ShopName"] as? String {
            self.shopName = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
    }
}

public class SubmitProductMatchResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var submittedAt: String?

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
            if self.submittedAt != nil {
                map["SubmittedAt"] = self.submittedAt!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["SubmittedAt"] as? String {
                self.submittedAt = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
        }
    }
    public var code: String?

    public var data: SubmitProductMatchResponseBody.Data?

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
            var model = SubmitProductMatchResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class SubmitProductMatchResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitProductMatchResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitProductMatchResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TextCorrectRequest : Tea.TeaModel {
    public var sourceLanguage: String?

    public var sourceText: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceText != nil {
            map["SourceText"] = self.sourceText!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceText"] as? String {
            self.sourceText = value
        }
    }
}

public class TextCorrectResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var correctedText: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.correctedText != nil {
                map["CorrectedText"] = self.correctedText!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CorrectedText"] as? String {
                self.correctedText = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: TextCorrectResponseBody.Data?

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
            var model = TextCorrectResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class TextCorrectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TextCorrectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TextCorrectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TextTranslateRequest : Tea.TeaModel {
    public var bizName: String?

    public var formatType: String?

    public var glossary: String?

    public var sourceLanguage: String?

    public var sourceTextList: [String]?

    public var targetLanguage: String?

    public var translateScene: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizName != nil {
            map["BizName"] = self.bizName!
        }
        if self.formatType != nil {
            map["FormatType"] = self.formatType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceTextList != nil {
            map["SourceTextList"] = self.sourceTextList!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translateScene != nil {
            map["TranslateScene"] = self.translateScene!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizName"] as? String {
            self.bizName = value
        }
        if let value = dict["FormatType"] as? String {
            self.formatType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceTextList"] as? [String] {
            self.sourceTextList = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslateScene"] as? String {
            self.translateScene = value
        }
    }
}

public class TextTranslateShrinkRequest : Tea.TeaModel {
    public var bizName: String?

    public var formatType: String?

    public var glossary: String?

    public var sourceLanguage: String?

    public var sourceTextListShrink: String?

    public var targetLanguage: String?

    public var translateScene: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizName != nil {
            map["BizName"] = self.bizName!
        }
        if self.formatType != nil {
            map["FormatType"] = self.formatType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceTextListShrink != nil {
            map["SourceTextList"] = self.sourceTextListShrink!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translateScene != nil {
            map["TranslateScene"] = self.translateScene!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizName"] as? String {
            self.bizName = value
        }
        if let value = dict["FormatType"] as? String {
            self.formatType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceTextList"] as? String {
            self.sourceTextListShrink = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslateScene"] as? String {
            self.translateScene = value
        }
    }
}

public class TextTranslateResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Translations : Tea.TeaModel {
            public var characters: Int64?

            public var detectedLanguage: String?

            public var translatedText: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.characters != nil {
                    map["Characters"] = self.characters!
                }
                if self.detectedLanguage != nil {
                    map["DetectedLanguage"] = self.detectedLanguage!
                }
                if self.translatedText != nil {
                    map["TranslatedText"] = self.translatedText!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Characters"] as? Int64 {
                    self.characters = value
                }
                if let value = dict["DetectedLanguage"] as? String {
                    self.detectedLanguage = value
                }
                if let value = dict["TranslatedText"] as? String {
                    self.translatedText = value
                }
            }
        }
        public var translations: [TextTranslateResponseBody.Data.Translations]?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.translations != nil {
                var tmp : [Any] = []
                for k in self.translations! {
                    tmp.append(k.toMap())
                }
                map["Translations"] = tmp
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Translations"] as? [Any?] {
                var tmp : [TextTranslateResponseBody.Data.Translations] = []
                for v in value {
                    if v != nil {
                        var model = TextTranslateResponseBody.Data.Translations()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.translations = tmp
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: TextTranslateResponseBody.Data?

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
            var model = TextTranslateResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class TextTranslateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TextTranslateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TextTranslateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TextTranslateAsyncRequest : Tea.TeaModel {
    public var bizId: String?

    public var bizName: String?

    public var formatType: String?

    public var glossary: String?

    public var sourceLanguage: String?

    public var sourceTextList: [String]?

    public var targetLanguage: String?

    public var translateScene: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.bizName != nil {
            map["BizName"] = self.bizName!
        }
        if self.formatType != nil {
            map["FormatType"] = self.formatType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceTextList != nil {
            map["SourceTextList"] = self.sourceTextList!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translateScene != nil {
            map["TranslateScene"] = self.translateScene!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["BizName"] as? String {
            self.bizName = value
        }
        if let value = dict["FormatType"] as? String {
            self.formatType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceTextList"] as? [String] {
            self.sourceTextList = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslateScene"] as? String {
            self.translateScene = value
        }
    }
}

public class TextTranslateAsyncShrinkRequest : Tea.TeaModel {
    public var bizId: String?

    public var bizName: String?

    public var formatType: String?

    public var glossary: String?

    public var sourceLanguage: String?

    public var sourceTextListShrink: String?

    public var targetLanguage: String?

    public var translateScene: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizId != nil {
            map["BizId"] = self.bizId!
        }
        if self.bizName != nil {
            map["BizName"] = self.bizName!
        }
        if self.formatType != nil {
            map["FormatType"] = self.formatType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.sourceTextListShrink != nil {
            map["SourceTextList"] = self.sourceTextListShrink!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.translateScene != nil {
            map["TranslateScene"] = self.translateScene!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizId"] as? String {
            self.bizId = value
        }
        if let value = dict["BizName"] as? String {
            self.bizName = value
        }
        if let value = dict["FormatType"] as? String {
            self.formatType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SourceTextList"] as? String {
            self.sourceTextListShrink = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TranslateScene"] as? String {
            self.translateScene = value
        }
    }
}

public class TextTranslateAsyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: TextTranslateAsyncResponseBody.Data?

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
            var model = TextTranslateAsyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class TextTranslateAsyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TextTranslateAsyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = TextTranslateAsyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateDisplayKnowledgeRequest : Tea.TeaModel {
    public class Records : Tea.TeaModel {
        public var imageUrl: String?

        public var recordId: Int64?

        public var skuId: String?

        public var skuName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.imageUrl != nil {
                map["ImageUrl"] = self.imageUrl!
            }
            if self.recordId != nil {
                map["RecordId"] = self.recordId!
            }
            if self.skuId != nil {
                map["SkuId"] = self.skuId!
            }
            if self.skuName != nil {
                map["SkuName"] = self.skuName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ImageUrl"] as? String {
                self.imageUrl = value
            }
            if let value = dict["RecordId"] as? Int64 {
                self.recordId = value
            }
            if let value = dict["SkuId"] as? String {
                self.skuId = value
            }
            if let value = dict["SkuName"] as? String {
                self.skuName = value
            }
        }
    }
    public var ragId: String?

    public var records: [UpdateDisplayKnowledgeRequest.Records]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.records != nil {
            var tmp : [Any] = []
            for k in self.records! {
                tmp.append(k.toMap())
            }
            map["Records"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["Records"] as? [Any?] {
            var tmp : [UpdateDisplayKnowledgeRequest.Records] = []
            for v in value {
                if v != nil {
                    var model = UpdateDisplayKnowledgeRequest.Records()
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

public class UpdateDisplayKnowledgeShrinkRequest : Tea.TeaModel {
    public var ragId: String?

    public var recordsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ragId != nil {
            map["RagId"] = self.ragId!
        }
        if self.recordsShrink != nil {
            map["Records"] = self.recordsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RagId"] as? String {
            self.ragId = value
        }
        if let value = dict["Records"] as? String {
            self.recordsShrink = value
        }
    }
}

public class UpdateDisplayKnowledgeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Results : Tea.TeaModel {
            public var errorCode: String?

            public var errorMessage: String?

            public var index: Int32?

            public var recordId: Int64?

            public var skuId: String?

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
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["ErrorMessage"] = self.errorMessage!
                }
                if self.index != nil {
                    map["Index"] = self.index!
                }
                if self.recordId != nil {
                    map["RecordId"] = self.recordId!
                }
                if self.skuId != nil {
                    map["SkuId"] = self.skuId!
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
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["Index"] as? Int32 {
                    self.index = value
                }
                if let value = dict["RecordId"] as? Int64 {
                    self.recordId = value
                }
                if let value = dict["SkuId"] as? String {
                    self.skuId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["Success"] as? Bool {
                    self.success = value
                }
            }
        }
        public var acceptedCount: Int32?

        public var errorCode: String?

        public var errorMessage: String?

        public var failedCount: Int32?

        public var knowledgeBaseStatus: String?

        public var ragId: String?

        public var results: [UpdateDisplayKnowledgeResponseBody.Data.Results]?

        public var success: Bool?

        public var taskId: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.acceptedCount != nil {
                map["AcceptedCount"] = self.acceptedCount!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.failedCount != nil {
                map["FailedCount"] = self.failedCount!
            }
            if self.knowledgeBaseStatus != nil {
                map["KnowledgeBaseStatus"] = self.knowledgeBaseStatus!
            }
            if self.ragId != nil {
                map["RagId"] = self.ragId!
            }
            if self.results != nil {
                var tmp : [Any] = []
                for k in self.results! {
                    tmp.append(k.toMap())
                }
                map["Results"] = tmp
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AcceptedCount"] as? Int32 {
                self.acceptedCount = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["FailedCount"] as? Int32 {
                self.failedCount = value
            }
            if let value = dict["KnowledgeBaseStatus"] as? String {
                self.knowledgeBaseStatus = value
            }
            if let value = dict["RagId"] as? String {
                self.ragId = value
            }
            if let value = dict["Results"] as? [Any?] {
                var tmp : [UpdateDisplayKnowledgeResponseBody.Data.Results] = []
                for v in value {
                    if v != nil {
                        var model = UpdateDisplayKnowledgeResponseBody.Data.Results()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.results = tmp
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: UpdateDisplayKnowledgeResponseBody.Data?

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
            var model = UpdateDisplayKnowledgeResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class UpdateDisplayKnowledgeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateDisplayKnowledgeResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateDisplayKnowledgeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VacancyDetectionRequest : Tea.TeaModel {
    public var imageUrl: String?

    public var systemPrompt: String?

    public var userPrompt: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.systemPrompt != nil {
            map["SystemPrompt"] = self.systemPrompt!
        }
        if self.userPrompt != nil {
            map["UserPrompt"] = self.userPrompt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["SystemPrompt"] as? String {
            self.systemPrompt = value
        }
        if let value = dict["UserPrompt"] as? String {
            self.userPrompt = value
        }
    }
}

public class VacancyDetectionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var taskId: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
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
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: VacancyDetectionResponseBody.Data?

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
            var model = VacancyDetectionResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class VacancyDetectionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VacancyDetectionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VacancyDetectionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VacancyDetectionSyncRequest : Tea.TeaModel {
    public var image: String?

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
        if self.image != nil {
            map["Image"] = self.image!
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
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class VacancyDetectionSyncResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var result: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.result != nil {
                map["Result"] = self.result!
            }
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Result"] as? String {
                self.result = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: VacancyDetectionSyncResponseBody.Data?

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
            var model = VacancyDetectionSyncResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class VacancyDetectionSyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VacancyDetectionSyncResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VacancyDetectionSyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VideoGenerationRequest : Tea.TeaModel {
    public class Input : Tea.TeaModel {
        public class AssetBindings : Tea.TeaModel {
            public var assetIndex: Int32?

            public var description_: String?

            public var slot: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.assetIndex != nil {
                    map["AssetIndex"] = self.assetIndex!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.slot != nil {
                    map["Slot"] = self.slot!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AssetIndex"] as? Int32 {
                    self.assetIndex = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Slot"] as? String {
                    self.slot = value
                }
            }
        }
        public var assetBindings: [VideoGenerationRequest.Input.AssetBindings]?

        public var extra: [String: Any]?

        public var images: [String]?

        public var orbitProfile: String?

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
            if self.assetBindings != nil {
                var tmp : [Any] = []
                for k in self.assetBindings! {
                    tmp.append(k.toMap())
                }
                map["AssetBindings"] = tmp
            }
            if self.extra != nil {
                map["Extra"] = self.extra!
            }
            if self.images != nil {
                map["Images"] = self.images!
            }
            if self.orbitProfile != nil {
                map["OrbitProfile"] = self.orbitProfile!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AssetBindings"] as? [Any?] {
                var tmp : [VideoGenerationRequest.Input.AssetBindings] = []
                for v in value {
                    if v != nil {
                        var model = VideoGenerationRequest.Input.AssetBindings()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.assetBindings = tmp
            }
            if let value = dict["Extra"] as? [String: Any] {
                self.extra = value
            }
            if let value = dict["Images"] as? [String] {
                self.images = value
            }
            if let value = dict["OrbitProfile"] as? String {
                self.orbitProfile = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
        }
    }
    public class Intent : Tea.TeaModel {
        public var channel: String?

        public var goal: String?

        public var script: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.channel != nil {
                map["Channel"] = self.channel!
            }
            if self.goal != nil {
                map["Goal"] = self.goal!
            }
            if self.script != nil {
                map["Script"] = self.script!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Channel"] as? String {
                self.channel = value
            }
            if let value = dict["Goal"] as? String {
                self.goal = value
            }
            if let value = dict["Script"] as? String {
                self.script = value
            }
        }
    }
    public class Output : Tea.TeaModel {
        public var duration: Int64?

        public var quality: String?

        public var ratio: String?

        public override init() {
            super.init()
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
            if self.quality != nil {
                map["Quality"] = self.quality!
            }
            if self.ratio != nil {
                map["Ratio"] = self.ratio!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Duration"] as? Int64 {
                self.duration = value
            }
            if let value = dict["Quality"] as? String {
                self.quality = value
            }
            if let value = dict["Ratio"] as? String {
                self.ratio = value
            }
        }
    }
    public var input: VideoGenerationRequest.Input?

    public var intent: VideoGenerationRequest.Intent?

    public var output: VideoGenerationRequest.Output?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.input?.validate()
        try self.intent?.validate()
        try self.output?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.input != nil {
            map["Input"] = self.input?.toMap()
        }
        if self.intent != nil {
            map["Intent"] = self.intent?.toMap()
        }
        if self.output != nil {
            map["Output"] = self.output?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Input"] as? [String: Any?] {
            var model = VideoGenerationRequest.Input()
            model.fromMap(value)
            self.input = model
        }
        if let value = dict["Intent"] as? [String: Any?] {
            var model = VideoGenerationRequest.Intent()
            model.fromMap(value)
            self.intent = model
        }
        if let value = dict["Output"] as? [String: Any?] {
            var model = VideoGenerationRequest.Output()
            model.fromMap(value)
            self.output = model
        }
    }
}

public class VideoGenerationShrinkRequest : Tea.TeaModel {
    public var inputShrink: String?

    public var intentShrink: String?

    public var outputShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.inputShrink != nil {
            map["Input"] = self.inputShrink!
        }
        if self.intentShrink != nil {
            map["Intent"] = self.intentShrink!
        }
        if self.outputShrink != nil {
            map["Output"] = self.outputShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Input"] as? String {
            self.inputShrink = value
        }
        if let value = dict["Intent"] as? String {
            self.intentShrink = value
        }
        if let value = dict["Output"] as? String {
            self.outputShrink = value
        }
    }
}

public class VideoGenerationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var taskId: String?

        public var usageMap: [String: Int64]?

        public override init() {
            super.init()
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
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Int64] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: VideoGenerationResponseBody.Data?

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
            var model = VideoGenerationResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class VideoGenerationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VideoGenerationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VideoGenerationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VideoTranslationRequest : Tea.TeaModel {
    public var bizCode: String?

    public var capabilities: [String]?

    public var enableLipSync: Bool?

    public var enableQualityCheck: Bool?

    public var enhanceSpeechClarity: Bool?

    public var eraseOnly: Bool?

    public var removeLogo: Bool?

    public var sourceLanguage: String?

    public var subtitleMode: String?

    public var targetLanguage: String?

    public var videoUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizCode != nil {
            map["BizCode"] = self.bizCode!
        }
        if self.capabilities != nil {
            map["Capabilities"] = self.capabilities!
        }
        if self.enableLipSync != nil {
            map["EnableLipSync"] = self.enableLipSync!
        }
        if self.enableQualityCheck != nil {
            map["EnableQualityCheck"] = self.enableQualityCheck!
        }
        if self.enhanceSpeechClarity != nil {
            map["EnhanceSpeechClarity"] = self.enhanceSpeechClarity!
        }
        if self.eraseOnly != nil {
            map["EraseOnly"] = self.eraseOnly!
        }
        if self.removeLogo != nil {
            map["RemoveLogo"] = self.removeLogo!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.subtitleMode != nil {
            map["SubtitleMode"] = self.subtitleMode!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.videoUrl != nil {
            map["VideoUrl"] = self.videoUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizCode"] as? String {
            self.bizCode = value
        }
        if let value = dict["Capabilities"] as? [String] {
            self.capabilities = value
        }
        if let value = dict["EnableLipSync"] as? Bool {
            self.enableLipSync = value
        }
        if let value = dict["EnableQualityCheck"] as? Bool {
            self.enableQualityCheck = value
        }
        if let value = dict["EnhanceSpeechClarity"] as? Bool {
            self.enhanceSpeechClarity = value
        }
        if let value = dict["EraseOnly"] as? Bool {
            self.eraseOnly = value
        }
        if let value = dict["RemoveLogo"] as? Bool {
            self.removeLogo = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SubtitleMode"] as? String {
            self.subtitleMode = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["VideoUrl"] as? String {
            self.videoUrl = value
        }
    }
}

public class VideoTranslationShrinkRequest : Tea.TeaModel {
    public var bizCode: String?

    public var capabilitiesShrink: String?

    public var enableLipSync: Bool?

    public var enableQualityCheck: Bool?

    public var enhanceSpeechClarity: Bool?

    public var eraseOnly: Bool?

    public var removeLogo: Bool?

    public var sourceLanguage: String?

    public var subtitleMode: String?

    public var targetLanguage: String?

    public var videoUrl: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bizCode != nil {
            map["BizCode"] = self.bizCode!
        }
        if self.capabilitiesShrink != nil {
            map["Capabilities"] = self.capabilitiesShrink!
        }
        if self.enableLipSync != nil {
            map["EnableLipSync"] = self.enableLipSync!
        }
        if self.enableQualityCheck != nil {
            map["EnableQualityCheck"] = self.enableQualityCheck!
        }
        if self.enhanceSpeechClarity != nil {
            map["EnhanceSpeechClarity"] = self.enhanceSpeechClarity!
        }
        if self.eraseOnly != nil {
            map["EraseOnly"] = self.eraseOnly!
        }
        if self.removeLogo != nil {
            map["RemoveLogo"] = self.removeLogo!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.subtitleMode != nil {
            map["SubtitleMode"] = self.subtitleMode!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.videoUrl != nil {
            map["VideoUrl"] = self.videoUrl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BizCode"] as? String {
            self.bizCode = value
        }
        if let value = dict["Capabilities"] as? String {
            self.capabilitiesShrink = value
        }
        if let value = dict["EnableLipSync"] as? Bool {
            self.enableLipSync = value
        }
        if let value = dict["EnableQualityCheck"] as? Bool {
            self.enableQualityCheck = value
        }
        if let value = dict["EnhanceSpeechClarity"] as? Bool {
            self.enhanceSpeechClarity = value
        }
        if let value = dict["EraseOnly"] as? Bool {
            self.eraseOnly = value
        }
        if let value = dict["RemoveLogo"] as? Bool {
            self.removeLogo = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["SubtitleMode"] as? String {
            self.subtitleMode = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["VideoUrl"] as? String {
            self.videoUrl = value
        }
    }
}

public class VideoTranslationResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: VideoTranslationResponseBody.Data?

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
            var model = VideoTranslationResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class VideoTranslationResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VideoTranslationResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VideoTranslationResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VirtualTryOnRequest : Tea.TeaModel {
    public var clothImageUrl: String?

    public var clothType: String?

    public var modelImageUrl: String?

    public var resolution: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clothImageUrl != nil {
            map["ClothImageUrl"] = self.clothImageUrl!
        }
        if self.clothType != nil {
            map["ClothType"] = self.clothType!
        }
        if self.modelImageUrl != nil {
            map["ModelImageUrl"] = self.modelImageUrl!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClothImageUrl"] as? String {
            self.clothImageUrl = value
        }
        if let value = dict["ClothType"] as? String {
            self.clothType = value
        }
        if let value = dict["ModelImageUrl"] as? String {
            self.modelImageUrl = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
    }
}

public class VirtualTryOnResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var taskId: String?

        public var usageMap: [String: Any]?

        public override init() {
            super.init()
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
            if self.usageMap != nil {
                map["UsageMap"] = self.usageMap!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UsageMap"] as? [String: Any] {
                self.usageMap = value
            }
        }
    }
    public var code: String?

    public var data: VirtualTryOnResponseBody.Data?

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
            var model = VirtualTryOnResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class VirtualTryOnResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VirtualTryOnResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VirtualTryOnResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VisionFlowRequest : Tea.TeaModel {
    public var ability: [Int32]?

    public var backGroundType: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var isFilter: Bool?

    public var mask: String?

    public var nonobjectDetectElements: [Int32]?

    public var nonobjectRemoveElements: [Int32]?

    public var objectDetectElements: [Int32]?

    public var objectRemoveElements: [Int32]?

    public var sourceLanguage: String?

    public var targetHeight: Int32?

    public var targetLanguage: String?

    public var targetWidth: Int32?

    public var translatingBrandInTheProduct: Bool?

    public var upscaleFactor: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ability != nil {
            map["Ability"] = self.ability!
        }
        if self.backGroundType != nil {
            map["BackGroundType"] = self.backGroundType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.isFilter != nil {
            map["IsFilter"] = self.isFilter!
        }
        if self.mask != nil {
            map["Mask"] = self.mask!
        }
        if self.nonobjectDetectElements != nil {
            map["NonobjectDetectElements"] = self.nonobjectDetectElements!
        }
        if self.nonobjectRemoveElements != nil {
            map["NonobjectRemoveElements"] = self.nonobjectRemoveElements!
        }
        if self.objectDetectElements != nil {
            map["ObjectDetectElements"] = self.objectDetectElements!
        }
        if self.objectRemoveElements != nil {
            map["ObjectRemoveElements"] = self.objectRemoveElements!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetHeight != nil {
            map["TargetHeight"] = self.targetHeight!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.targetWidth != nil {
            map["TargetWidth"] = self.targetWidth!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.upscaleFactor != nil {
            map["UpscaleFactor"] = self.upscaleFactor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Ability"] as? [Int32] {
            self.ability = value
        }
        if let value = dict["BackGroundType"] as? String {
            self.backGroundType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["IsFilter"] as? Bool {
            self.isFilter = value
        }
        if let value = dict["Mask"] as? String {
            self.mask = value
        }
        if let value = dict["NonobjectDetectElements"] as? [Int32] {
            self.nonobjectDetectElements = value
        }
        if let value = dict["NonobjectRemoveElements"] as? [Int32] {
            self.nonobjectRemoveElements = value
        }
        if let value = dict["ObjectDetectElements"] as? [Int32] {
            self.objectDetectElements = value
        }
        if let value = dict["ObjectRemoveElements"] as? [Int32] {
            self.objectRemoveElements = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetHeight"] as? Int32 {
            self.targetHeight = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TargetWidth"] as? Int32 {
            self.targetWidth = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UpscaleFactor"] as? Int32 {
            self.upscaleFactor = value
        }
    }
}

public class VisionFlowShrinkRequest : Tea.TeaModel {
    public var abilityShrink: String?

    public var backGroundType: String?

    public var glossary: String?

    public var imageUrl: String?

    public var includingProductArea: Bool?

    public var isFilter: Bool?

    public var mask: String?

    public var nonobjectDetectElementsShrink: String?

    public var nonobjectRemoveElementsShrink: String?

    public var objectDetectElementsShrink: String?

    public var objectRemoveElementsShrink: String?

    public var sourceLanguage: String?

    public var targetHeight: Int32?

    public var targetLanguage: String?

    public var targetWidth: Int32?

    public var translatingBrandInTheProduct: Bool?

    public var upscaleFactor: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.abilityShrink != nil {
            map["Ability"] = self.abilityShrink!
        }
        if self.backGroundType != nil {
            map["BackGroundType"] = self.backGroundType!
        }
        if self.glossary != nil {
            map["Glossary"] = self.glossary!
        }
        if self.imageUrl != nil {
            map["ImageUrl"] = self.imageUrl!
        }
        if self.includingProductArea != nil {
            map["IncludingProductArea"] = self.includingProductArea!
        }
        if self.isFilter != nil {
            map["IsFilter"] = self.isFilter!
        }
        if self.mask != nil {
            map["Mask"] = self.mask!
        }
        if self.nonobjectDetectElementsShrink != nil {
            map["NonobjectDetectElements"] = self.nonobjectDetectElementsShrink!
        }
        if self.nonobjectRemoveElementsShrink != nil {
            map["NonobjectRemoveElements"] = self.nonobjectRemoveElementsShrink!
        }
        if self.objectDetectElementsShrink != nil {
            map["ObjectDetectElements"] = self.objectDetectElementsShrink!
        }
        if self.objectRemoveElementsShrink != nil {
            map["ObjectRemoveElements"] = self.objectRemoveElementsShrink!
        }
        if self.sourceLanguage != nil {
            map["SourceLanguage"] = self.sourceLanguage!
        }
        if self.targetHeight != nil {
            map["TargetHeight"] = self.targetHeight!
        }
        if self.targetLanguage != nil {
            map["TargetLanguage"] = self.targetLanguage!
        }
        if self.targetWidth != nil {
            map["TargetWidth"] = self.targetWidth!
        }
        if self.translatingBrandInTheProduct != nil {
            map["TranslatingBrandInTheProduct"] = self.translatingBrandInTheProduct!
        }
        if self.upscaleFactor != nil {
            map["UpscaleFactor"] = self.upscaleFactor!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Ability"] as? String {
            self.abilityShrink = value
        }
        if let value = dict["BackGroundType"] as? String {
            self.backGroundType = value
        }
        if let value = dict["Glossary"] as? String {
            self.glossary = value
        }
        if let value = dict["ImageUrl"] as? String {
            self.imageUrl = value
        }
        if let value = dict["IncludingProductArea"] as? Bool {
            self.includingProductArea = value
        }
        if let value = dict["IsFilter"] as? Bool {
            self.isFilter = value
        }
        if let value = dict["Mask"] as? String {
            self.mask = value
        }
        if let value = dict["NonobjectDetectElements"] as? String {
            self.nonobjectDetectElementsShrink = value
        }
        if let value = dict["NonobjectRemoveElements"] as? String {
            self.nonobjectRemoveElementsShrink = value
        }
        if let value = dict["ObjectDetectElements"] as? String {
            self.objectDetectElementsShrink = value
        }
        if let value = dict["ObjectRemoveElements"] as? String {
            self.objectRemoveElementsShrink = value
        }
        if let value = dict["SourceLanguage"] as? String {
            self.sourceLanguage = value
        }
        if let value = dict["TargetHeight"] as? Int32 {
            self.targetHeight = value
        }
        if let value = dict["TargetLanguage"] as? String {
            self.targetLanguage = value
        }
        if let value = dict["TargetWidth"] as? Int32 {
            self.targetWidth = value
        }
        if let value = dict["TranslatingBrandInTheProduct"] as? Bool {
            self.translatingBrandInTheProduct = value
        }
        if let value = dict["UpscaleFactor"] as? Int32 {
            self.upscaleFactor = value
        }
    }
}

public class VisionFlowResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
    public var code: String?

    public var data: VisionFlowResponseBody.Data?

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
            var model = VisionFlowResponseBody.Data()
            model.fromMap(value)
            self.data = model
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

public class VisionFlowResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VisionFlowResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VisionFlowResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
