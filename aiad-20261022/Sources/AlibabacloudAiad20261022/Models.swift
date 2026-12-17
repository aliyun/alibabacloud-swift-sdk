import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class BatchGetMediaInfosRequest : Tea.TeaModel {
    public var mediaIds: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mediaIds != nil {
            map["MediaIds"] = self.mediaIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MediaIds"] as? [String] {
            self.mediaIds = value
        }
    }
}

public class BatchGetMediaInfosShrinkRequest : Tea.TeaModel {
    public var mediaIdsShrink: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mediaIdsShrink != nil {
            map["MediaIds"] = self.mediaIdsShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MediaIds"] as? String {
            self.mediaIdsShrink = value
        }
    }
}

public class BatchGetMediaInfosResponseBody : Tea.TeaModel {
    public class MediaInfos : Tea.TeaModel {
        public class Watermark : Tea.TeaModel {
            public var coverUrl: String?

            public var displayErrorMessage: String?

            public var durationMs: Int64?

            public var errorCode: String?

            public var errorMessage: String?

            public var fileName: String?

            public var fileSize: Int64?

            public var fileUrl: String?

            public var height: Int64?

            public var mediaId: String?

            public var mediaType: String?

            public var status: String?

            public var title: String?

            public var width: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.coverUrl != nil {
                    map["CoverUrl"] = self.coverUrl!
                }
                if self.displayErrorMessage != nil {
                    map["DisplayErrorMessage"] = self.displayErrorMessage!
                }
                if self.durationMs != nil {
                    map["DurationMs"] = self.durationMs!
                }
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["ErrorMessage"] = self.errorMessage!
                }
                if self.fileName != nil {
                    map["FileName"] = self.fileName!
                }
                if self.fileSize != nil {
                    map["FileSize"] = self.fileSize!
                }
                if self.fileUrl != nil {
                    map["FileUrl"] = self.fileUrl!
                }
                if self.height != nil {
                    map["Height"] = self.height!
                }
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaType != nil {
                    map["MediaType"] = self.mediaType!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.title != nil {
                    map["Title"] = self.title!
                }
                if self.width != nil {
                    map["Width"] = self.width!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CoverUrl"] as? String {
                    self.coverUrl = value
                }
                if let value = dict["DisplayErrorMessage"] as? String {
                    self.displayErrorMessage = value
                }
                if let value = dict["DurationMs"] as? Int64 {
                    self.durationMs = value
                }
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["FileName"] as? String {
                    self.fileName = value
                }
                if let value = dict["FileSize"] as? Int64 {
                    self.fileSize = value
                }
                if let value = dict["FileUrl"] as? String {
                    self.fileUrl = value
                }
                if let value = dict["Height"] as? Int64 {
                    self.height = value
                }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaType"] as? String {
                    self.mediaType = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["Title"] as? String {
                    self.title = value
                }
                if let value = dict["Width"] as? Int64 {
                    self.width = value
                }
            }
        }
        public var coverUrl: String?

        public var creationTime: Int64?

        public var durationMs: Int64?

        public var dynamicMetadata: [String: String]?

        public var fileName: String?

        public var fileSize: Int64?

        public var fileUrl: String?

        public var height: Int64?

        public var mediaId: String?

        public var mediaType: String?

        public var sourceType: String?

        public var status: String?

        public var title: String?

        public var watermark: BatchGetMediaInfosResponseBody.MediaInfos.Watermark?

        public var width: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.watermark?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.coverUrl != nil {
                map["CoverUrl"] = self.coverUrl!
            }
            if self.creationTime != nil {
                map["CreationTime"] = self.creationTime!
            }
            if self.durationMs != nil {
                map["DurationMs"] = self.durationMs!
            }
            if self.dynamicMetadata != nil {
                map["DynamicMetadata"] = self.dynamicMetadata!
            }
            if self.fileName != nil {
                map["FileName"] = self.fileName!
            }
            if self.fileSize != nil {
                map["FileSize"] = self.fileSize!
            }
            if self.fileUrl != nil {
                map["FileUrl"] = self.fileUrl!
            }
            if self.height != nil {
                map["Height"] = self.height!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.mediaType != nil {
                map["MediaType"] = self.mediaType!
            }
            if self.sourceType != nil {
                map["SourceType"] = self.sourceType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            if self.watermark != nil {
                map["Watermark"] = self.watermark?.toMap()
            }
            if self.width != nil {
                map["Width"] = self.width!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CoverUrl"] as? String {
                self.coverUrl = value
            }
            if let value = dict["CreationTime"] as? Int64 {
                self.creationTime = value
            }
            if let value = dict["DurationMs"] as? Int64 {
                self.durationMs = value
            }
            if let value = dict["DynamicMetadata"] as? [String: String] {
                self.dynamicMetadata = value
            }
            if let value = dict["FileName"] as? String {
                self.fileName = value
            }
            if let value = dict["FileSize"] as? Int64 {
                self.fileSize = value
            }
            if let value = dict["FileUrl"] as? String {
                self.fileUrl = value
            }
            if let value = dict["Height"] as? Int64 {
                self.height = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["MediaType"] as? String {
                self.mediaType = value
            }
            if let value = dict["SourceType"] as? String {
                self.sourceType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
            if let value = dict["Watermark"] as? [String: Any?] {
                var model = BatchGetMediaInfosResponseBody.MediaInfos.Watermark()
                model.fromMap(value)
                self.watermark = model
            }
            if let value = dict["Width"] as? Int64 {
                self.width = value
            }
        }
    }
    public var ignoredList: [String]?

    public var mediaInfos: [BatchGetMediaInfosResponseBody.MediaInfos]?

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
        if self.ignoredList != nil {
            map["IgnoredList"] = self.ignoredList!
        }
        if self.mediaInfos != nil {
            var tmp : [Any] = []
            for k in self.mediaInfos! {
                tmp.append(k.toMap())
            }
            map["MediaInfos"] = tmp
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
        if let value = dict["IgnoredList"] as? [String] {
            self.ignoredList = value
        }
        if let value = dict["MediaInfos"] as? [Any?] {
            var tmp : [BatchGetMediaInfosResponseBody.MediaInfos] = []
            for v in value {
                if v != nil {
                    var model = BatchGetMediaInfosResponseBody.MediaInfos()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.mediaInfos = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class BatchGetMediaInfosResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: BatchGetMediaInfosResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = BatchGetMediaInfosResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ConfirmUploadRequest : Tea.TeaModel {
    public var uploadRecordId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.uploadRecordId != nil {
            map["UploadRecordId"] = self.uploadRecordId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["UploadRecordId"] as? String {
            self.uploadRecordId = value
        }
    }
}

public class ConfirmUploadResponseBody : Tea.TeaModel {
    public var bucket: String?

    public var endpoint: String?

    public var fileSize: Int64?

    public var mediaId: String?

    public var objectKey: String?

    public var requestId: String?

    public var status: String?

    public var success: Bool?

    public var uploadRecordId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucket != nil {
            map["Bucket"] = self.bucket!
        }
        if self.endpoint != nil {
            map["Endpoint"] = self.endpoint!
        }
        if self.fileSize != nil {
            map["FileSize"] = self.fileSize!
        }
        if self.mediaId != nil {
            map["MediaId"] = self.mediaId!
        }
        if self.objectKey != nil {
            map["ObjectKey"] = self.objectKey!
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
        if self.uploadRecordId != nil {
            map["UploadRecordId"] = self.uploadRecordId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Bucket"] as? String {
            self.bucket = value
        }
        if let value = dict["Endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["FileSize"] as? Int64 {
            self.fileSize = value
        }
        if let value = dict["MediaId"] as? String {
            self.mediaId = value
        }
        if let value = dict["ObjectKey"] as? String {
            self.objectKey = value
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
        if let value = dict["UploadRecordId"] as? String {
            self.uploadRecordId = value
        }
    }
}

public class ConfirmUploadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ConfirmUploadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ConfirmUploadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateOssUploadRequest : Tea.TeaModel {
    public var clientToken: String?

    public var fileExt: String?

    public var fileName: String?

    public var fileType: String?

    public override init() {
        super.init()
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
        if self.fileExt != nil {
            map["FileExt"] = self.fileExt!
        }
        if self.fileName != nil {
            map["FileName"] = self.fileName!
        }
        if self.fileType != nil {
            map["FileType"] = self.fileType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["FileExt"] as? String {
            self.fileExt = value
        }
        if let value = dict["FileName"] as? String {
            self.fileName = value
        }
        if let value = dict["FileType"] as? String {
            self.fileType = value
        }
    }
}

public class CreateOssUploadResponseBody : Tea.TeaModel {
    public var accessKeyId: String?

    public var accessKeySecret: String?

    public var bucket: String?

    public var endpoint: String?

    public var expiration: String?

    public var objectKey: String?

    public var previewUrl: String?

    public var region: String?

    public var requestId: String?

    public var securityToken: String?

    public var success: Bool?

    public var uploadRecordId: String?

    public override init() {
        super.init()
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
        if self.accessKeySecret != nil {
            map["AccessKeySecret"] = self.accessKeySecret!
        }
        if self.bucket != nil {
            map["Bucket"] = self.bucket!
        }
        if self.endpoint != nil {
            map["Endpoint"] = self.endpoint!
        }
        if self.expiration != nil {
            map["Expiration"] = self.expiration!
        }
        if self.objectKey != nil {
            map["ObjectKey"] = self.objectKey!
        }
        if self.previewUrl != nil {
            map["PreviewUrl"] = self.previewUrl!
        }
        if self.region != nil {
            map["Region"] = self.region!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.uploadRecordId != nil {
            map["UploadRecordId"] = self.uploadRecordId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessKeyId"] as? String {
            self.accessKeyId = value
        }
        if let value = dict["AccessKeySecret"] as? String {
            self.accessKeySecret = value
        }
        if let value = dict["Bucket"] as? String {
            self.bucket = value
        }
        if let value = dict["Endpoint"] as? String {
            self.endpoint = value
        }
        if let value = dict["Expiration"] as? String {
            self.expiration = value
        }
        if let value = dict["ObjectKey"] as? String {
            self.objectKey = value
        }
        if let value = dict["PreviewUrl"] as? String {
            self.previewUrl = value
        }
        if let value = dict["Region"] as? String {
            self.region = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["UploadRecordId"] as? String {
            self.uploadRecordId = value
        }
    }
}

public class CreateOssUploadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateOssUploadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateOssUploadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetAiGenerationWithSuperResolutionJobRequest : Tea.TeaModel {
    public var jobId: String?

    public var teamId: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.teamId != nil {
            map["TeamId"] = self.teamId!
        }
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["TeamId"] as? String {
            self.teamId = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class GetAiGenerationWithSuperResolutionJobResponseBody : Tea.TeaModel {
    public class Job : Tea.TeaModel {
        public class InputAssets : Tea.TeaModel {
            public var index: Int32?

            public var mediaId: String?

            public var slot: String?

            public var uploadRecordId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.index != nil {
                    map["Index"] = self.index!
                }
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.slot != nil {
                    map["Slot"] = self.slot!
                }
                if self.uploadRecordId != nil {
                    map["UploadRecordId"] = self.uploadRecordId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Index"] as? Int32 {
                    self.index = value
                }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["Slot"] as? String {
                    self.slot = value
                }
                if let value = dict["UploadRecordId"] as? String {
                    self.uploadRecordId = value
                }
            }
        }
        public class JobParams : Tea.TeaModel {
            public var enableAudio: Bool?

            public var promptExtend: Bool?

            public var seed: Int64?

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
                if self.enableAudio != nil {
                    map["EnableAudio"] = self.enableAudio!
                }
                if self.promptExtend != nil {
                    map["PromptExtend"] = self.promptExtend!
                }
                if self.seed != nil {
                    map["Seed"] = self.seed!
                }
                if self.watermark != nil {
                    map["Watermark"] = self.watermark!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EnableAudio"] as? Bool {
                    self.enableAudio = value
                }
                if let value = dict["PromptExtend"] as? Bool {
                    self.promptExtend = value
                }
                if let value = dict["Seed"] as? Int64 {
                    self.seed = value
                }
                if let value = dict["Watermark"] as? Bool {
                    self.watermark = value
                }
            }
        }
        public class Outputs : Tea.TeaModel {
            public var mediaId: String?

            public var mediaUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaUrl != nil {
                    map["MediaUrl"] = self.mediaUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaUrl"] as? String {
                    self.mediaUrl = value
                }
            }
        }
        public class SuperResolution : Tea.TeaModel {
            public var algoType: String?

            public var strength: String?

            public var targetResolution: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.algoType != nil {
                    map["AlgoType"] = self.algoType!
                }
                if self.strength != nil {
                    map["Strength"] = self.strength!
                }
                if self.targetResolution != nil {
                    map["TargetResolution"] = self.targetResolution!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AlgoType"] as? String {
                    self.algoType = value
                }
                if let value = dict["Strength"] as? String {
                    self.strength = value
                }
                if let value = dict["TargetResolution"] as? Int32 {
                    self.targetResolution = value
                }
            }
        }
        public var aspectRatio: String?

        public var duration: Int32?

        public var errorMessage: String?

        public var gmtCreateTime: String?

        public var inputAssets: [GetAiGenerationWithSuperResolutionJobResponseBody.Job.InputAssets]?

        public var jobId: String?

        public var jobParams: GetAiGenerationWithSuperResolutionJobResponseBody.Job.JobParams?

        public var jobType: String?

        public var model: String?

        public var outputs: [GetAiGenerationWithSuperResolutionJobResponseBody.Job.Outputs]?

        public var prompt: String?

        public var resolution: String?

        public var status: String?

        public var superResolution: GetAiGenerationWithSuperResolutionJobResponseBody.Job.SuperResolution?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.jobParams?.validate()
            try self.superResolution?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aspectRatio != nil {
                map["AspectRatio"] = self.aspectRatio!
            }
            if self.duration != nil {
                map["Duration"] = self.duration!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.inputAssets != nil {
                var tmp : [Any] = []
                for k in self.inputAssets! {
                    tmp.append(k.toMap())
                }
                map["InputAssets"] = tmp
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.jobParams != nil {
                map["JobParams"] = self.jobParams?.toMap()
            }
            if self.jobType != nil {
                map["JobType"] = self.jobType!
            }
            if self.model != nil {
                map["Model"] = self.model!
            }
            if self.outputs != nil {
                var tmp : [Any] = []
                for k in self.outputs! {
                    tmp.append(k.toMap())
                }
                map["Outputs"] = tmp
            }
            if self.prompt != nil {
                map["Prompt"] = self.prompt!
            }
            if self.resolution != nil {
                map["Resolution"] = self.resolution!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.superResolution != nil {
                map["SuperResolution"] = self.superResolution?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AspectRatio"] as? String {
                self.aspectRatio = value
            }
            if let value = dict["Duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["InputAssets"] as? [Any?] {
                var tmp : [GetAiGenerationWithSuperResolutionJobResponseBody.Job.InputAssets] = []
                for v in value {
                    if v != nil {
                        var model = GetAiGenerationWithSuperResolutionJobResponseBody.Job.InputAssets()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputAssets = tmp
            }
            if let value = dict["JobId"] as? String {
                self.jobId = value
            }
            if let value = dict["JobParams"] as? [String: Any?] {
                var model = GetAiGenerationWithSuperResolutionJobResponseBody.Job.JobParams()
                model.fromMap(value)
                self.jobParams = model
            }
            if let value = dict["JobType"] as? String {
                self.jobType = value
            }
            if let value = dict["Model"] as? String {
                self.model = value
            }
            if let value = dict["Outputs"] as? [Any?] {
                var tmp : [GetAiGenerationWithSuperResolutionJobResponseBody.Job.Outputs] = []
                for v in value {
                    if v != nil {
                        var model = GetAiGenerationWithSuperResolutionJobResponseBody.Job.Outputs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.outputs = tmp
            }
            if let value = dict["Prompt"] as? String {
                self.prompt = value
            }
            if let value = dict["Resolution"] as? String {
                self.resolution = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["SuperResolution"] as? [String: Any?] {
                var model = GetAiGenerationWithSuperResolutionJobResponseBody.Job.SuperResolution()
                model.fromMap(value)
                self.superResolution = model
            }
        }
    }
    public var job: GetAiGenerationWithSuperResolutionJobResponseBody.Job?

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
        try self.job?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.job != nil {
            map["Job"] = self.job?.toMap()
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
        if let value = dict["Job"] as? [String: Any?] {
            var model = GetAiGenerationWithSuperResolutionJobResponseBody.Job()
            model.fromMap(value)
            self.job = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetAiGenerationWithSuperResolutionJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetAiGenerationWithSuperResolutionJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetAiGenerationWithSuperResolutionJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetMediaInfoRequest : Tea.TeaModel {
    public var mediaId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mediaId != nil {
            map["MediaId"] = self.mediaId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MediaId"] as? String {
            self.mediaId = value
        }
    }
}

public class GetMediaInfoResponseBody : Tea.TeaModel {
    public class MediaInfo : Tea.TeaModel {
        public class Watermark : Tea.TeaModel {
            public var coverUrl: String?

            public var displayErrorMessage: String?

            public var durationMs: Int64?

            public var errorCode: String?

            public var errorMessage: String?

            public var fileName: String?

            public var fileSize: Int64?

            public var fileUrl: String?

            public var height: Int64?

            public var mediaId: String?

            public var mediaType: String?

            public var status: String?

            public var title: String?

            public var width: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.coverUrl != nil {
                    map["CoverUrl"] = self.coverUrl!
                }
                if self.displayErrorMessage != nil {
                    map["DisplayErrorMessage"] = self.displayErrorMessage!
                }
                if self.durationMs != nil {
                    map["DurationMs"] = self.durationMs!
                }
                if self.errorCode != nil {
                    map["ErrorCode"] = self.errorCode!
                }
                if self.errorMessage != nil {
                    map["ErrorMessage"] = self.errorMessage!
                }
                if self.fileName != nil {
                    map["FileName"] = self.fileName!
                }
                if self.fileSize != nil {
                    map["FileSize"] = self.fileSize!
                }
                if self.fileUrl != nil {
                    map["FileUrl"] = self.fileUrl!
                }
                if self.height != nil {
                    map["Height"] = self.height!
                }
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaType != nil {
                    map["MediaType"] = self.mediaType!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.title != nil {
                    map["Title"] = self.title!
                }
                if self.width != nil {
                    map["Width"] = self.width!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CoverUrl"] as? String {
                    self.coverUrl = value
                }
                if let value = dict["DisplayErrorMessage"] as? String {
                    self.displayErrorMessage = value
                }
                if let value = dict["DurationMs"] as? Int64 {
                    self.durationMs = value
                }
                if let value = dict["ErrorCode"] as? String {
                    self.errorCode = value
                }
                if let value = dict["ErrorMessage"] as? String {
                    self.errorMessage = value
                }
                if let value = dict["FileName"] as? String {
                    self.fileName = value
                }
                if let value = dict["FileSize"] as? Int64 {
                    self.fileSize = value
                }
                if let value = dict["FileUrl"] as? String {
                    self.fileUrl = value
                }
                if let value = dict["Height"] as? Int64 {
                    self.height = value
                }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaType"] as? String {
                    self.mediaType = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["Title"] as? String {
                    self.title = value
                }
                if let value = dict["Width"] as? Int64 {
                    self.width = value
                }
            }
        }
        public var coverUrl: String?

        public var creationTime: Int64?

        public var durationMs: Int64?

        public var dynamicMetadata: [String: String]?

        public var fileName: String?

        public var fileSize: Int64?

        public var fileUrl: String?

        public var height: Int64?

        public var mediaId: String?

        public var mediaType: String?

        public var sourceType: String?

        public var status: String?

        public var title: String?

        public var watermark: GetMediaInfoResponseBody.MediaInfo.Watermark?

        public var width: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.watermark?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.coverUrl != nil {
                map["CoverUrl"] = self.coverUrl!
            }
            if self.creationTime != nil {
                map["CreationTime"] = self.creationTime!
            }
            if self.durationMs != nil {
                map["DurationMs"] = self.durationMs!
            }
            if self.dynamicMetadata != nil {
                map["DynamicMetadata"] = self.dynamicMetadata!
            }
            if self.fileName != nil {
                map["FileName"] = self.fileName!
            }
            if self.fileSize != nil {
                map["FileSize"] = self.fileSize!
            }
            if self.fileUrl != nil {
                map["FileUrl"] = self.fileUrl!
            }
            if self.height != nil {
                map["Height"] = self.height!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.mediaType != nil {
                map["MediaType"] = self.mediaType!
            }
            if self.sourceType != nil {
                map["SourceType"] = self.sourceType!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            if self.watermark != nil {
                map["Watermark"] = self.watermark?.toMap()
            }
            if self.width != nil {
                map["Width"] = self.width!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CoverUrl"] as? String {
                self.coverUrl = value
            }
            if let value = dict["CreationTime"] as? Int64 {
                self.creationTime = value
            }
            if let value = dict["DurationMs"] as? Int64 {
                self.durationMs = value
            }
            if let value = dict["DynamicMetadata"] as? [String: String] {
                self.dynamicMetadata = value
            }
            if let value = dict["FileName"] as? String {
                self.fileName = value
            }
            if let value = dict["FileSize"] as? Int64 {
                self.fileSize = value
            }
            if let value = dict["FileUrl"] as? String {
                self.fileUrl = value
            }
            if let value = dict["Height"] as? Int64 {
                self.height = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["MediaType"] as? String {
                self.mediaType = value
            }
            if let value = dict["SourceType"] as? String {
                self.sourceType = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
            if let value = dict["Watermark"] as? [String: Any?] {
                var model = GetMediaInfoResponseBody.MediaInfo.Watermark()
                model.fromMap(value)
                self.watermark = model
            }
            if let value = dict["Width"] as? Int64 {
                self.width = value
            }
        }
    }
    public var mediaInfo: GetMediaInfoResponseBody.MediaInfo?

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
        try self.mediaInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.mediaInfo != nil {
            map["MediaInfo"] = self.mediaInfo?.toMap()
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
        if let value = dict["MediaInfo"] as? [String: Any?] {
            var model = GetMediaInfoResponseBody.MediaInfo()
            model.fromMap(value)
            self.mediaInfo = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetMediaInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetMediaInfoResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetMediaInfoResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetVideoAutoFlipJobRequest : Tea.TeaModel {
    public var jobId: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class GetVideoAutoFlipJobResponseBody : Tea.TeaModel {
    public class Job : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public var mediaId: String?

            public var mediaUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaUrl != nil {
                    map["MediaUrl"] = self.mediaUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaUrl"] as? String {
                    self.mediaUrl = value
                }
            }
        }
        public var currentStep: String?

        public var displayErrorMessage: String?

        public var errorCode: String?

        public var errorMessage: String?

        public var gmtCreateTime: String?

        public var gmtModifiedTime: String?

        public var jobId: String?

        public var mediaId: String?

        public var outputHeight: Int32?

        public var outputWidth: Int32?

        public var result: GetVideoAutoFlipJobResponseBody.Job.Result?

        public var retryable: Bool?

        public var status: String?

        public var userData: String?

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
            if self.currentStep != nil {
                map["CurrentStep"] = self.currentStep!
            }
            if self.displayErrorMessage != nil {
                map["DisplayErrorMessage"] = self.displayErrorMessage!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtModifiedTime != nil {
                map["GmtModifiedTime"] = self.gmtModifiedTime!
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.outputHeight != nil {
                map["OutputHeight"] = self.outputHeight!
            }
            if self.outputWidth != nil {
                map["OutputWidth"] = self.outputWidth!
            }
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.retryable != nil {
                map["Retryable"] = self.retryable!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.userData != nil {
                map["UserData"] = self.userData!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CurrentStep"] as? String {
                self.currentStep = value
            }
            if let value = dict["DisplayErrorMessage"] as? String {
                self.displayErrorMessage = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtModifiedTime"] as? String {
                self.gmtModifiedTime = value
            }
            if let value = dict["JobId"] as? String {
                self.jobId = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["OutputHeight"] as? Int32 {
                self.outputHeight = value
            }
            if let value = dict["OutputWidth"] as? Int32 {
                self.outputWidth = value
            }
            if let value = dict["Result"] as? [String: Any?] {
                var model = GetVideoAutoFlipJobResponseBody.Job.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["Retryable"] as? Bool {
                self.retryable = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UserData"] as? String {
                self.userData = value
            }
        }
    }
    public var job: GetVideoAutoFlipJobResponseBody.Job?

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
        try self.job?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.job != nil {
            map["Job"] = self.job?.toMap()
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
        if let value = dict["Job"] as? [String: Any?] {
            var model = GetVideoAutoFlipJobResponseBody.Job()
            model.fromMap(value)
            self.job = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetVideoAutoFlipJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetVideoAutoFlipJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetVideoAutoFlipJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetVideoSuperResolutionJobRequest : Tea.TeaModel {
    public var jobId: String?

    public var teamId: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.teamId != nil {
            map["TeamId"] = self.teamId!
        }
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["TeamId"] as? String {
            self.teamId = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class GetVideoSuperResolutionJobResponseBody : Tea.TeaModel {
    public class Job : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public var mediaId: String?

            public var mediaUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaUrl != nil {
                    map["MediaUrl"] = self.mediaUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaUrl"] as? String {
                    self.mediaUrl = value
                }
            }
        }
        public var algoType: String?

        public var currentStep: String?

        public var displayErrorMessage: String?

        public var errorCode: String?

        public var errorMessage: String?

        public var gmtCreateTime: String?

        public var gmtModifiedTime: String?

        public var jobId: String?

        public var mediaId: String?

        public var result: GetVideoSuperResolutionJobResponseBody.Job.Result?

        public var retryable: Bool?

        public var status: String?

        public var strength: String?

        public var targetResolution: Int32?

        public var userData: String?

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
            if self.algoType != nil {
                map["AlgoType"] = self.algoType!
            }
            if self.currentStep != nil {
                map["CurrentStep"] = self.currentStep!
            }
            if self.displayErrorMessage != nil {
                map["DisplayErrorMessage"] = self.displayErrorMessage!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtModifiedTime != nil {
                map["GmtModifiedTime"] = self.gmtModifiedTime!
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.retryable != nil {
                map["Retryable"] = self.retryable!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.strength != nil {
                map["Strength"] = self.strength!
            }
            if self.targetResolution != nil {
                map["TargetResolution"] = self.targetResolution!
            }
            if self.userData != nil {
                map["UserData"] = self.userData!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AlgoType"] as? String {
                self.algoType = value
            }
            if let value = dict["CurrentStep"] as? String {
                self.currentStep = value
            }
            if let value = dict["DisplayErrorMessage"] as? String {
                self.displayErrorMessage = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtModifiedTime"] as? String {
                self.gmtModifiedTime = value
            }
            if let value = dict["JobId"] as? String {
                self.jobId = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["Result"] as? [String: Any?] {
                var model = GetVideoSuperResolutionJobResponseBody.Job.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["Retryable"] as? Bool {
                self.retryable = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Strength"] as? String {
                self.strength = value
            }
            if let value = dict["TargetResolution"] as? Int32 {
                self.targetResolution = value
            }
            if let value = dict["UserData"] as? String {
                self.userData = value
            }
        }
    }
    public var job: GetVideoSuperResolutionJobResponseBody.Job?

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
        try self.job?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.job != nil {
            map["Job"] = self.job?.toMap()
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
        if let value = dict["Job"] as? [String: Any?] {
            var model = GetVideoSuperResolutionJobResponseBody.Job()
            model.fromMap(value)
            self.job = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetVideoSuperResolutionJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetVideoSuperResolutionJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetVideoSuperResolutionJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAiGenerationWithSuperResolutionJobRequest : Tea.TeaModel {
    public var endTime: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var startTime: String?

    public var statuses: [String]?

    public var teamId: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.statuses != nil {
            map["Statuses"] = self.statuses!
        }
        if self.teamId != nil {
            map["TeamId"] = self.teamId!
        }
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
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
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Statuses"] as? [String] {
            self.statuses = value
        }
        if let value = dict["TeamId"] as? String {
            self.teamId = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class ListAiGenerationWithSuperResolutionJobShrinkRequest : Tea.TeaModel {
    public var endTime: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var startTime: String?

    public var statusesShrink: String?

    public var teamId: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.statusesShrink != nil {
            map["Statuses"] = self.statusesShrink!
        }
        if self.teamId != nil {
            map["TeamId"] = self.teamId!
        }
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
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
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Statuses"] as? String {
            self.statusesShrink = value
        }
        if let value = dict["TeamId"] as? String {
            self.teamId = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class ListAiGenerationWithSuperResolutionJobResponseBody : Tea.TeaModel {
    public class Jobs : Tea.TeaModel {
        public class InputAssets : Tea.TeaModel {
            public var index: Int32?

            public var mediaId: String?

            public var slot: String?

            public var uploadRecordId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.index != nil {
                    map["Index"] = self.index!
                }
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.slot != nil {
                    map["Slot"] = self.slot!
                }
                if self.uploadRecordId != nil {
                    map["UploadRecordId"] = self.uploadRecordId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Index"] as? Int32 {
                    self.index = value
                }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["Slot"] as? String {
                    self.slot = value
                }
                if let value = dict["UploadRecordId"] as? String {
                    self.uploadRecordId = value
                }
            }
        }
        public class JobParams : Tea.TeaModel {
            public var enableAudio: Bool?

            public var promptExtend: Bool?

            public var seed: Int64?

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
                if self.enableAudio != nil {
                    map["EnableAudio"] = self.enableAudio!
                }
                if self.promptExtend != nil {
                    map["PromptExtend"] = self.promptExtend!
                }
                if self.seed != nil {
                    map["Seed"] = self.seed!
                }
                if self.watermark != nil {
                    map["Watermark"] = self.watermark!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["EnableAudio"] as? Bool {
                    self.enableAudio = value
                }
                if let value = dict["PromptExtend"] as? Bool {
                    self.promptExtend = value
                }
                if let value = dict["Seed"] as? Int64 {
                    self.seed = value
                }
                if let value = dict["Watermark"] as? Bool {
                    self.watermark = value
                }
            }
        }
        public class Outputs : Tea.TeaModel {
            public var mediaId: String?

            public var mediaUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaUrl != nil {
                    map["MediaUrl"] = self.mediaUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaUrl"] as? String {
                    self.mediaUrl = value
                }
            }
        }
        public class SuperResolution : Tea.TeaModel {
            public var algoType: String?

            public var strength: String?

            public var targetResolution: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.algoType != nil {
                    map["AlgoType"] = self.algoType!
                }
                if self.strength != nil {
                    map["Strength"] = self.strength!
                }
                if self.targetResolution != nil {
                    map["TargetResolution"] = self.targetResolution!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AlgoType"] as? String {
                    self.algoType = value
                }
                if let value = dict["Strength"] as? String {
                    self.strength = value
                }
                if let value = dict["TargetResolution"] as? Int32 {
                    self.targetResolution = value
                }
            }
        }
        public var aspectRatio: String?

        public var duration: Int32?

        public var errorMessage: String?

        public var gmtCreateTime: String?

        public var inputAssets: [ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.InputAssets]?

        public var jobId: String?

        public var jobParams: ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.JobParams?

        public var jobType: String?

        public var model: String?

        public var outputs: [ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.Outputs]?

        public var prompt: String?

        public var resolution: String?

        public var status: String?

        public var superResolution: ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.SuperResolution?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.jobParams?.validate()
            try self.superResolution?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aspectRatio != nil {
                map["AspectRatio"] = self.aspectRatio!
            }
            if self.duration != nil {
                map["Duration"] = self.duration!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.inputAssets != nil {
                var tmp : [Any] = []
                for k in self.inputAssets! {
                    tmp.append(k.toMap())
                }
                map["InputAssets"] = tmp
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.jobParams != nil {
                map["JobParams"] = self.jobParams?.toMap()
            }
            if self.jobType != nil {
                map["JobType"] = self.jobType!
            }
            if self.model != nil {
                map["Model"] = self.model!
            }
            if self.outputs != nil {
                var tmp : [Any] = []
                for k in self.outputs! {
                    tmp.append(k.toMap())
                }
                map["Outputs"] = tmp
            }
            if self.prompt != nil {
                map["Prompt"] = self.prompt!
            }
            if self.resolution != nil {
                map["Resolution"] = self.resolution!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.superResolution != nil {
                map["SuperResolution"] = self.superResolution?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AspectRatio"] as? String {
                self.aspectRatio = value
            }
            if let value = dict["Duration"] as? Int32 {
                self.duration = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["InputAssets"] as? [Any?] {
                var tmp : [ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.InputAssets] = []
                for v in value {
                    if v != nil {
                        var model = ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.InputAssets()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.inputAssets = tmp
            }
            if let value = dict["JobId"] as? String {
                self.jobId = value
            }
            if let value = dict["JobParams"] as? [String: Any?] {
                var model = ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.JobParams()
                model.fromMap(value)
                self.jobParams = model
            }
            if let value = dict["JobType"] as? String {
                self.jobType = value
            }
            if let value = dict["Model"] as? String {
                self.model = value
            }
            if let value = dict["Outputs"] as? [Any?] {
                var tmp : [ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.Outputs] = []
                for v in value {
                    if v != nil {
                        var model = ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.Outputs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.outputs = tmp
            }
            if let value = dict["Prompt"] as? String {
                self.prompt = value
            }
            if let value = dict["Resolution"] as? String {
                self.resolution = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["SuperResolution"] as? [String: Any?] {
                var model = ListAiGenerationWithSuperResolutionJobResponseBody.Jobs.SuperResolution()
                model.fromMap(value)
                self.superResolution = model
            }
        }
    }
    public var jobs: [ListAiGenerationWithSuperResolutionJobResponseBody.Jobs]?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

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
        if self.jobs != nil {
            var tmp : [Any] = []
            for k in self.jobs! {
                tmp.append(k.toMap())
            }
            map["Jobs"] = tmp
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
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Jobs"] as? [Any?] {
            var tmp : [ListAiGenerationWithSuperResolutionJobResponseBody.Jobs] = []
            for v in value {
                if v != nil {
                    var model = ListAiGenerationWithSuperResolutionJobResponseBody.Jobs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobs = tmp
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
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListAiGenerationWithSuperResolutionJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAiGenerationWithSuperResolutionJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListAiGenerationWithSuperResolutionJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListVideoAutoFlipJobRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var status: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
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
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class ListVideoAutoFlipJobResponseBody : Tea.TeaModel {
    public class Jobs : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public var mediaId: String?

            public var mediaUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaUrl != nil {
                    map["MediaUrl"] = self.mediaUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaUrl"] as? String {
                    self.mediaUrl = value
                }
            }
        }
        public var currentStep: String?

        public var displayErrorMessage: String?

        public var errorCode: String?

        public var errorMessage: String?

        public var gmtCreateTime: String?

        public var gmtModifiedTime: String?

        public var jobId: String?

        public var mediaId: String?

        public var outputHeight: Int32?

        public var outputWidth: Int32?

        public var result: ListVideoAutoFlipJobResponseBody.Jobs.Result?

        public var retryable: Bool?

        public var status: String?

        public var userData: String?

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
            if self.currentStep != nil {
                map["CurrentStep"] = self.currentStep!
            }
            if self.displayErrorMessage != nil {
                map["DisplayErrorMessage"] = self.displayErrorMessage!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtModifiedTime != nil {
                map["GmtModifiedTime"] = self.gmtModifiedTime!
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.outputHeight != nil {
                map["OutputHeight"] = self.outputHeight!
            }
            if self.outputWidth != nil {
                map["OutputWidth"] = self.outputWidth!
            }
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.retryable != nil {
                map["Retryable"] = self.retryable!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.userData != nil {
                map["UserData"] = self.userData!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CurrentStep"] as? String {
                self.currentStep = value
            }
            if let value = dict["DisplayErrorMessage"] as? String {
                self.displayErrorMessage = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtModifiedTime"] as? String {
                self.gmtModifiedTime = value
            }
            if let value = dict["JobId"] as? String {
                self.jobId = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["OutputHeight"] as? Int32 {
                self.outputHeight = value
            }
            if let value = dict["OutputWidth"] as? Int32 {
                self.outputWidth = value
            }
            if let value = dict["Result"] as? [String: Any?] {
                var model = ListVideoAutoFlipJobResponseBody.Jobs.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["Retryable"] as? Bool {
                self.retryable = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UserData"] as? String {
                self.userData = value
            }
        }
    }
    public var jobs: [ListVideoAutoFlipJobResponseBody.Jobs]?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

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
        if self.jobs != nil {
            var tmp : [Any] = []
            for k in self.jobs! {
                tmp.append(k.toMap())
            }
            map["Jobs"] = tmp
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
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Jobs"] as? [Any?] {
            var tmp : [ListVideoAutoFlipJobResponseBody.Jobs] = []
            for v in value {
                if v != nil {
                    var model = ListVideoAutoFlipJobResponseBody.Jobs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobs = tmp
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
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListVideoAutoFlipJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListVideoAutoFlipJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListVideoAutoFlipJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListVideoSuperResolutionJobRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var status: String?

    public var teamId: String?

    public var yikeLang: String?

    public override init() {
        super.init()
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
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.teamId != nil {
            map["TeamId"] = self.teamId!
        }
        if self.yikeLang != nil {
            map["YikeLang"] = self.yikeLang!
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
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["TeamId"] as? String {
            self.teamId = value
        }
        if let value = dict["YikeLang"] as? String {
            self.yikeLang = value
        }
    }
}

public class ListVideoSuperResolutionJobResponseBody : Tea.TeaModel {
    public class Jobs : Tea.TeaModel {
        public class Result : Tea.TeaModel {
            public var mediaId: String?

            public var mediaUrl: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.mediaId != nil {
                    map["MediaId"] = self.mediaId!
                }
                if self.mediaUrl != nil {
                    map["MediaUrl"] = self.mediaUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MediaId"] as? String {
                    self.mediaId = value
                }
                if let value = dict["MediaUrl"] as? String {
                    self.mediaUrl = value
                }
            }
        }
        public var algoType: String?

        public var currentStep: String?

        public var displayErrorMessage: String?

        public var errorCode: String?

        public var errorMessage: String?

        public var gmtCreateTime: String?

        public var gmtModifiedTime: String?

        public var jobId: String?

        public var mediaId: String?

        public var result: ListVideoSuperResolutionJobResponseBody.Jobs.Result?

        public var retryable: Bool?

        public var status: String?

        public var strength: String?

        public var targetResolution: Int32?

        public var userData: String?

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
            if self.algoType != nil {
                map["AlgoType"] = self.algoType!
            }
            if self.currentStep != nil {
                map["CurrentStep"] = self.currentStep!
            }
            if self.displayErrorMessage != nil {
                map["DisplayErrorMessage"] = self.displayErrorMessage!
            }
            if self.errorCode != nil {
                map["ErrorCode"] = self.errorCode!
            }
            if self.errorMessage != nil {
                map["ErrorMessage"] = self.errorMessage!
            }
            if self.gmtCreateTime != nil {
                map["GmtCreateTime"] = self.gmtCreateTime!
            }
            if self.gmtModifiedTime != nil {
                map["GmtModifiedTime"] = self.gmtModifiedTime!
            }
            if self.jobId != nil {
                map["JobId"] = self.jobId!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.result != nil {
                map["Result"] = self.result?.toMap()
            }
            if self.retryable != nil {
                map["Retryable"] = self.retryable!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.strength != nil {
                map["Strength"] = self.strength!
            }
            if self.targetResolution != nil {
                map["TargetResolution"] = self.targetResolution!
            }
            if self.userData != nil {
                map["UserData"] = self.userData!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AlgoType"] as? String {
                self.algoType = value
            }
            if let value = dict["CurrentStep"] as? String {
                self.currentStep = value
            }
            if let value = dict["DisplayErrorMessage"] as? String {
                self.displayErrorMessage = value
            }
            if let value = dict["ErrorCode"] as? String {
                self.errorCode = value
            }
            if let value = dict["ErrorMessage"] as? String {
                self.errorMessage = value
            }
            if let value = dict["GmtCreateTime"] as? String {
                self.gmtCreateTime = value
            }
            if let value = dict["GmtModifiedTime"] as? String {
                self.gmtModifiedTime = value
            }
            if let value = dict["JobId"] as? String {
                self.jobId = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["Result"] as? [String: Any?] {
                var model = ListVideoSuperResolutionJobResponseBody.Jobs.Result()
                model.fromMap(value)
                self.result = model
            }
            if let value = dict["Retryable"] as? Bool {
                self.retryable = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Strength"] as? String {
                self.strength = value
            }
            if let value = dict["TargetResolution"] as? Int32 {
                self.targetResolution = value
            }
            if let value = dict["UserData"] as? String {
                self.userData = value
            }
        }
    }
    public var jobs: [ListVideoSuperResolutionJobResponseBody.Jobs]?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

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
        if self.jobs != nil {
            var tmp : [Any] = []
            for k in self.jobs! {
                tmp.append(k.toMap())
            }
            map["Jobs"] = tmp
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
        if self.total != nil {
            map["Total"] = self.total!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Jobs"] as? [Any?] {
            var tmp : [ListVideoSuperResolutionJobResponseBody.Jobs] = []
            for v in value {
                if v != nil {
                    var model = ListVideoSuperResolutionJobResponseBody.Jobs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.jobs = tmp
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
        if let value = dict["Total"] as? Int64 {
            self.total = value
        }
    }
}

public class ListVideoSuperResolutionJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListVideoSuperResolutionJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListVideoSuperResolutionJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitAiGenerationWithSuperResolutionJobRequest : Tea.TeaModel {
    public class InputAssets : Tea.TeaModel {
        public var index: Int32?

        public var mediaId: String?

        public var slot: String?

        public var uploadRecordId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.index != nil {
                map["Index"] = self.index!
            }
            if self.mediaId != nil {
                map["MediaId"] = self.mediaId!
            }
            if self.slot != nil {
                map["Slot"] = self.slot!
            }
            if self.uploadRecordId != nil {
                map["UploadRecordId"] = self.uploadRecordId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Index"] as? Int32 {
                self.index = value
            }
            if let value = dict["MediaId"] as? String {
                self.mediaId = value
            }
            if let value = dict["Slot"] as? String {
                self.slot = value
            }
            if let value = dict["UploadRecordId"] as? String {
                self.uploadRecordId = value
            }
        }
    }
    public class JobParams : Tea.TeaModel {
        public var enableAudio: Bool?

        public var promptExtend: Bool?

        public var seed: Int64?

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
            if self.enableAudio != nil {
                map["EnableAudio"] = self.enableAudio!
            }
            if self.promptExtend != nil {
                map["PromptExtend"] = self.promptExtend!
            }
            if self.seed != nil {
                map["Seed"] = self.seed!
            }
            if self.watermark != nil {
                map["Watermark"] = self.watermark!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EnableAudio"] as? Bool {
                self.enableAudio = value
            }
            if let value = dict["PromptExtend"] as? Bool {
                self.promptExtend = value
            }
            if let value = dict["Seed"] as? Int64 {
                self.seed = value
            }
            if let value = dict["Watermark"] as? Bool {
                self.watermark = value
            }
        }
    }
    public class SuperResolution : Tea.TeaModel {
        public var algoType: String?

        public var strength: String?

        public var targetResolution: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.algoType != nil {
                map["AlgoType"] = self.algoType!
            }
            if self.strength != nil {
                map["Strength"] = self.strength!
            }
            if self.targetResolution != nil {
                map["TargetResolution"] = self.targetResolution!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AlgoType"] as? String {
                self.algoType = value
            }
            if let value = dict["Strength"] as? String {
                self.strength = value
            }
            if let value = dict["TargetResolution"] as? Int32 {
                self.targetResolution = value
            }
        }
    }
    public var aspectRatio: String?

    public var clientToken: String?

    public var duration: Int32?

    public var inputAssets: [SubmitAiGenerationWithSuperResolutionJobRequest.InputAssets]?

    public var jobParams: SubmitAiGenerationWithSuperResolutionJobRequest.JobParams?

    public var jobType: String?

    public var model: String?

    public var prompt: String?

    public var resolution: String?

    public var superResolution: SubmitAiGenerationWithSuperResolutionJobRequest.SuperResolution?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.jobParams?.validate()
        try self.superResolution?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aspectRatio != nil {
            map["AspectRatio"] = self.aspectRatio!
        }
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.inputAssets != nil {
            var tmp : [Any] = []
            for k in self.inputAssets! {
                tmp.append(k.toMap())
            }
            map["InputAssets"] = tmp
        }
        if self.jobParams != nil {
            map["JobParams"] = self.jobParams?.toMap()
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.superResolution != nil {
            map["SuperResolution"] = self.superResolution?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AspectRatio"] as? String {
            self.aspectRatio = value
        }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["Duration"] as? Int32 {
            self.duration = value
        }
        if let value = dict["InputAssets"] as? [Any?] {
            var tmp : [SubmitAiGenerationWithSuperResolutionJobRequest.InputAssets] = []
            for v in value {
                if v != nil {
                    var model = SubmitAiGenerationWithSuperResolutionJobRequest.InputAssets()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.inputAssets = tmp
        }
        if let value = dict["JobParams"] as? [String: Any?] {
            var model = SubmitAiGenerationWithSuperResolutionJobRequest.JobParams()
            model.fromMap(value)
            self.jobParams = model
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["SuperResolution"] as? [String: Any?] {
            var model = SubmitAiGenerationWithSuperResolutionJobRequest.SuperResolution()
            model.fromMap(value)
            self.superResolution = model
        }
    }
}

public class SubmitAiGenerationWithSuperResolutionJobShrinkRequest : Tea.TeaModel {
    public var aspectRatio: String?

    public var clientToken: String?

    public var duration: Int32?

    public var inputAssetsShrink: String?

    public var jobParamsShrink: String?

    public var jobType: String?

    public var model: String?

    public var prompt: String?

    public var resolution: String?

    public var superResolutionShrink: String?

    public override init() {
        super.init()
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
            map["AspectRatio"] = self.aspectRatio!
        }
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.duration != nil {
            map["Duration"] = self.duration!
        }
        if self.inputAssetsShrink != nil {
            map["InputAssets"] = self.inputAssetsShrink!
        }
        if self.jobParamsShrink != nil {
            map["JobParams"] = self.jobParamsShrink!
        }
        if self.jobType != nil {
            map["JobType"] = self.jobType!
        }
        if self.model != nil {
            map["Model"] = self.model!
        }
        if self.prompt != nil {
            map["Prompt"] = self.prompt!
        }
        if self.resolution != nil {
            map["Resolution"] = self.resolution!
        }
        if self.superResolutionShrink != nil {
            map["SuperResolution"] = self.superResolutionShrink!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AspectRatio"] as? String {
            self.aspectRatio = value
        }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["Duration"] as? Int32 {
            self.duration = value
        }
        if let value = dict["InputAssets"] as? String {
            self.inputAssetsShrink = value
        }
        if let value = dict["JobParams"] as? String {
            self.jobParamsShrink = value
        }
        if let value = dict["JobType"] as? String {
            self.jobType = value
        }
        if let value = dict["Model"] as? String {
            self.model = value
        }
        if let value = dict["Prompt"] as? String {
            self.prompt = value
        }
        if let value = dict["Resolution"] as? String {
            self.resolution = value
        }
        if let value = dict["SuperResolution"] as? String {
            self.superResolutionShrink = value
        }
    }
}

public class SubmitAiGenerationWithSuperResolutionJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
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
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SubmitAiGenerationWithSuperResolutionJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitAiGenerationWithSuperResolutionJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitAiGenerationWithSuperResolutionJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitVideoAutoFlipJobRequest : Tea.TeaModel {
    public var clientToken: String?

    public var mediaId: String?

    public var outputHeight: Int32?

    public var outputWidth: Int32?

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
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.mediaId != nil {
            map["MediaId"] = self.mediaId!
        }
        if self.outputHeight != nil {
            map["OutputHeight"] = self.outputHeight!
        }
        if self.outputWidth != nil {
            map["OutputWidth"] = self.outputWidth!
        }
        if self.userData != nil {
            map["UserData"] = self.userData!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["MediaId"] as? String {
            self.mediaId = value
        }
        if let value = dict["OutputHeight"] as? Int32 {
            self.outputHeight = value
        }
        if let value = dict["OutputWidth"] as? Int32 {
            self.outputWidth = value
        }
        if let value = dict["UserData"] as? String {
            self.userData = value
        }
    }
}

public class SubmitVideoAutoFlipJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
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
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SubmitVideoAutoFlipJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitVideoAutoFlipJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitVideoAutoFlipJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitVideoSuperResolutionJobRequest : Tea.TeaModel {
    public var algoType: String?

    public var clientToken: String?

    public var mediaId: String?

    public var strength: String?

    public var targetResolution: Int32?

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
        if self.algoType != nil {
            map["AlgoType"] = self.algoType!
        }
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.mediaId != nil {
            map["MediaId"] = self.mediaId!
        }
        if self.strength != nil {
            map["Strength"] = self.strength!
        }
        if self.targetResolution != nil {
            map["TargetResolution"] = self.targetResolution!
        }
        if self.userData != nil {
            map["UserData"] = self.userData!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AlgoType"] as? String {
            self.algoType = value
        }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["MediaId"] as? String {
            self.mediaId = value
        }
        if let value = dict["Strength"] as? String {
            self.strength = value
        }
        if let value = dict["TargetResolution"] as? Int32 {
            self.targetResolution = value
        }
        if let value = dict["UserData"] as? String {
            self.userData = value
        }
    }
}

public class SubmitVideoSuperResolutionJobResponseBody : Tea.TeaModel {
    public var jobId: String?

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
        if self.jobId != nil {
            map["JobId"] = self.jobId!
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
        if let value = dict["JobId"] as? String {
            self.jobId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class SubmitVideoSuperResolutionJobResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitVideoSuperResolutionJobResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitVideoSuperResolutionJobResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
