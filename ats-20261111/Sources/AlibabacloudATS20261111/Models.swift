import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class CancelSessionRunRequest : Tea.TeaModel {
    public var runId: String?

    public var sessionId: String?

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
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CancelSessionRunResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var runId: String?

        public var sessionId: String?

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
            if self.runId != nil {
                map["RunId"] = self.runId!
            }
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["RunId"] as? String {
                self.runId = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var data: CancelSessionRunResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CancelSessionRunResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CancelSessionRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CancelSessionRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CancelSessionRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CompleteUploadRequest : Tea.TeaModel {
    public var clientToken: String?

    public var uploadId: String?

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
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.uploadId != nil {
            map["UploadId"] = self.uploadId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["UploadId"] as? String {
            self.uploadId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CompleteUploadResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
        public class MaterialRef : Tea.TeaModel {
            public var sha256: String?

            public var sizeBytes: Int64?

            public var uploadId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.sha256 != nil {
                    map["Sha256"] = self.sha256!
                }
                if self.sizeBytes != nil {
                    map["SizeBytes"] = self.sizeBytes!
                }
                if self.uploadId != nil {
                    map["UploadId"] = self.uploadId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Sha256"] as? String {
                    self.sha256 = value
                }
                if let value = dict["SizeBytes"] as? Int64 {
                    self.sizeBytes = value
                }
                if let value = dict["UploadId"] as? String {
                    self.uploadId = value
                }
            }
        }
        public var actualSizeBytes: Int64?

        public var error: CompleteUploadResponseBody.Data.Error?

        public var expiresAt: String?

        public var fileName: String?

        public var materialRef: CompleteUploadResponseBody.Data.MaterialRef?

        public var parseStatus: String?

        public var purpose: String?

        public var status: String?

        public var uploadId: String?

        public var verifiedSha256: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.error?.validate()
            try self.materialRef?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.actualSizeBytes != nil {
                map["ActualSizeBytes"] = self.actualSizeBytes!
            }
            if self.error != nil {
                map["Error"] = self.error?.toMap()
            }
            if self.expiresAt != nil {
                map["ExpiresAt"] = self.expiresAt!
            }
            if self.fileName != nil {
                map["FileName"] = self.fileName!
            }
            if self.materialRef != nil {
                map["MaterialRef"] = self.materialRef?.toMap()
            }
            if self.parseStatus != nil {
                map["ParseStatus"] = self.parseStatus!
            }
            if self.purpose != nil {
                map["Purpose"] = self.purpose!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.uploadId != nil {
                map["UploadId"] = self.uploadId!
            }
            if self.verifiedSha256 != nil {
                map["VerifiedSha256"] = self.verifiedSha256!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ActualSizeBytes"] as? Int64 {
                self.actualSizeBytes = value
            }
            if let value = dict["Error"] as? [String: Any?] {
                var model = CompleteUploadResponseBody.Data.Error()
                model.fromMap(value)
                self.error = model
            }
            if let value = dict["ExpiresAt"] as? String {
                self.expiresAt = value
            }
            if let value = dict["FileName"] as? String {
                self.fileName = value
            }
            if let value = dict["MaterialRef"] as? [String: Any?] {
                var model = CompleteUploadResponseBody.Data.MaterialRef()
                model.fromMap(value)
                self.materialRef = model
            }
            if let value = dict["ParseStatus"] as? String {
                self.parseStatus = value
            }
            if let value = dict["Purpose"] as? String {
                self.purpose = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["UploadId"] as? String {
                self.uploadId = value
            }
            if let value = dict["VerifiedSha256"] as? String {
                self.verifiedSha256 = value
            }
        }
    }
    public var data: CompleteUploadResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CompleteUploadResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CompleteUploadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CompleteUploadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CompleteUploadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateKnowledgeFileRequest : Tea.TeaModel {
    public var clientToken: String?

    public var knowledgeBaseId: String?

    public var relativePath: String?

    public var uploadId: String?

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
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.knowledgeBaseId != nil {
            map["KnowledgeBaseId"] = self.knowledgeBaseId!
        }
        if self.relativePath != nil {
            map["RelativePath"] = self.relativePath!
        }
        if self.uploadId != nil {
            map["UploadId"] = self.uploadId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["KnowledgeBaseId"] as? String {
            self.knowledgeBaseId = value
        }
        if let value = dict["RelativePath"] as? String {
            self.relativePath = value
        }
        if let value = dict["UploadId"] as? String {
            self.uploadId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateKnowledgeFileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var digest: String?

        public var fileId: String?

        public var knowledgeBaseId: String?

        public var name: String?

        public var parseStatus: String?

        public var relativePath: String?

        public var sizeBytes: Int64?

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
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.fileId != nil {
                map["FileId"] = self.fileId!
            }
            if self.knowledgeBaseId != nil {
                map["KnowledgeBaseId"] = self.knowledgeBaseId!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.parseStatus != nil {
                map["ParseStatus"] = self.parseStatus!
            }
            if self.relativePath != nil {
                map["RelativePath"] = self.relativePath!
            }
            if self.sizeBytes != nil {
                map["SizeBytes"] = self.sizeBytes!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["FileId"] as? String {
                self.fileId = value
            }
            if let value = dict["KnowledgeBaseId"] as? String {
                self.knowledgeBaseId = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["ParseStatus"] as? String {
                self.parseStatus = value
            }
            if let value = dict["RelativePath"] as? String {
                self.relativePath = value
            }
            if let value = dict["SizeBytes"] as? Int64 {
                self.sizeBytes = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var data: CreateKnowledgeFileResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateKnowledgeFileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateKnowledgeFileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateKnowledgeFileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateKnowledgeFileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateSessionRequest : Tea.TeaModel {
    public var clientToken: String?

    public var modelTier: String?

    public var thinkingOption: String?

    public var title: String?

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
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.modelTier != nil {
            map["ModelTier"] = self.modelTier!
        }
        if self.thinkingOption != nil {
            map["ThinkingOption"] = self.thinkingOption!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["ModelTier"] as? String {
            self.modelTier = value
        }
        if let value = dict["ThinkingOption"] as? String {
            self.thinkingOption = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateSessionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var archived: Bool?

        public var archivedAt: String?

        public var createdAt: String?

        public var lifecycleETag: String?

        public var modelTier: String?

        public var revision: Int64?

        public var sessionId: String?

        public var thinkingOption: String?

        public var title: String?

        public var updatedAt: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.archived != nil {
                map["Archived"] = self.archived!
            }
            if self.archivedAt != nil {
                map["ArchivedAt"] = self.archivedAt!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.lifecycleETag != nil {
                map["LifecycleETag"] = self.lifecycleETag!
            }
            if self.modelTier != nil {
                map["ModelTier"] = self.modelTier!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.thinkingOption != nil {
                map["ThinkingOption"] = self.thinkingOption!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            if self.updatedAt != nil {
                map["UpdatedAt"] = self.updatedAt!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Archived"] as? Bool {
                self.archived = value
            }
            if let value = dict["ArchivedAt"] as? String {
                self.archivedAt = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["LifecycleETag"] as? String {
                self.lifecycleETag = value
            }
            if let value = dict["ModelTier"] as? String {
                self.modelTier = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["ThinkingOption"] as? String {
                self.thinkingOption = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
            if let value = dict["UpdatedAt"] as? String {
                self.updatedAt = value
            }
        }
    }
    public var data: CreateSessionResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateSessionResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateUploadRequest : Tea.TeaModel {
    public class TargetRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var clientToken: String?

    public var fileName: String?

    public var purpose: String?

    public var sha256: String?

    public var sizeBytes: Int64?

    public var targetRef: CreateUploadRequest.TargetRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.targetRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.fileName != nil {
            map["FileName"] = self.fileName!
        }
        if self.purpose != nil {
            map["Purpose"] = self.purpose!
        }
        if self.sha256 != nil {
            map["Sha256"] = self.sha256!
        }
        if self.sizeBytes != nil {
            map["SizeBytes"] = self.sizeBytes!
        }
        if self.targetRef != nil {
            map["TargetRef"] = self.targetRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["FileName"] as? String {
            self.fileName = value
        }
        if let value = dict["Purpose"] as? String {
            self.purpose = value
        }
        if let value = dict["Sha256"] as? String {
            self.sha256 = value
        }
        if let value = dict["SizeBytes"] as? Int64 {
            self.sizeBytes = value
        }
        if let value = dict["TargetRef"] as? [String: Any?] {
            var model = CreateUploadRequest.TargetRef()
            model.fromMap(value)
            self.targetRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateUploadShrinkRequest : Tea.TeaModel {
    public var clientToken: String?

    public var fileName: String?

    public var purpose: String?

    public var sha256: String?

    public var sizeBytes: Int64?

    public var targetRefShrink: String?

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
        if self.clientToken != nil {
            map["ClientToken"] = self.clientToken!
        }
        if self.fileName != nil {
            map["FileName"] = self.fileName!
        }
        if self.purpose != nil {
            map["Purpose"] = self.purpose!
        }
        if self.sha256 != nil {
            map["Sha256"] = self.sha256!
        }
        if self.sizeBytes != nil {
            map["SizeBytes"] = self.sizeBytes!
        }
        if self.targetRefShrink != nil {
            map["TargetRef"] = self.targetRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["FileName"] as? String {
            self.fileName = value
        }
        if let value = dict["Purpose"] as? String {
            self.purpose = value
        }
        if let value = dict["Sha256"] as? String {
            self.sha256 = value
        }
        if let value = dict["SizeBytes"] as? Int64 {
            self.sizeBytes = value
        }
        if let value = dict["TargetRef"] as? String {
            self.targetRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class CreateUploadResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var expectedSha256: String?

        public var expiresAt: String?

        public var formFields: [String: String]?

        public var headers: [String: String]?

        public var method: String?

        public var purpose: String?

        public var requiredSizeBytes: Int64?

        public var uploadId: String?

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
            if self.expectedSha256 != nil {
                map["ExpectedSha256"] = self.expectedSha256!
            }
            if self.expiresAt != nil {
                map["ExpiresAt"] = self.expiresAt!
            }
            if self.formFields != nil {
                map["FormFields"] = self.formFields!
            }
            if self.headers != nil {
                map["Headers"] = self.headers!
            }
            if self.method != nil {
                map["Method"] = self.method!
            }
            if self.purpose != nil {
                map["Purpose"] = self.purpose!
            }
            if self.requiredSizeBytes != nil {
                map["RequiredSizeBytes"] = self.requiredSizeBytes!
            }
            if self.uploadId != nil {
                map["UploadId"] = self.uploadId!
            }
            if self.url != nil {
                map["Url"] = self.url!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ExpectedSha256"] as? String {
                self.expectedSha256 = value
            }
            if let value = dict["ExpiresAt"] as? String {
                self.expiresAt = value
            }
            if let value = dict["FormFields"] as? [String: String] {
                self.formFields = value
            }
            if let value = dict["Headers"] as? [String: String] {
                self.headers = value
            }
            if let value = dict["Method"] as? String {
                self.method = value
            }
            if let value = dict["Purpose"] as? String {
                self.purpose = value
            }
            if let value = dict["RequiredSizeBytes"] as? Int64 {
                self.requiredSizeBytes = value
            }
            if let value = dict["UploadId"] as? String {
                self.uploadId = value
            }
            if let value = dict["Url"] as? String {
                self.url = value
            }
        }
    }
    public var data: CreateUploadResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateUploadResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateUploadResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateUploadResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateUploadResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateWorkspaceRequest : Tea.TeaModel {
    public class ProbeTargets : Tea.TeaModel {
        public var address: String?

        public var port: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.address != nil {
                map["Address"] = self.address!
            }
            if self.port != nil {
                map["Port"] = self.port!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Address"] as? String {
                self.address = value
            }
            if let value = dict["Port"] as? Int64 {
                self.port = value
            }
        }
    }
    public var clientToken: String?

    public var customerVSwitchIds: [String]?

    public var customerVpcId: String?

    public var customerVpcRegion: String?

    public var description_: String?

    public var name: String?

    public var probeTargets: [CreateWorkspaceRequest.ProbeTargets]?

    public var securityGroupHintIds: [String]?

    public var testSubnetMode: String?

    public override init() {
        super.init()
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
        if self.customerVSwitchIds != nil {
            map["CustomerVSwitchIds"] = self.customerVSwitchIds!
        }
        if self.customerVpcId != nil {
            map["CustomerVpcId"] = self.customerVpcId!
        }
        if self.customerVpcRegion != nil {
            map["CustomerVpcRegion"] = self.customerVpcRegion!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.probeTargets != nil {
            var tmp : [Any] = []
            for k in self.probeTargets! {
                tmp.append(k.toMap())
            }
            map["ProbeTargets"] = tmp
        }
        if self.securityGroupHintIds != nil {
            map["SecurityGroupHintIds"] = self.securityGroupHintIds!
        }
        if self.testSubnetMode != nil {
            map["TestSubnetMode"] = self.testSubnetMode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["CustomerVSwitchIds"] as? [String] {
            self.customerVSwitchIds = value
        }
        if let value = dict["CustomerVpcId"] as? String {
            self.customerVpcId = value
        }
        if let value = dict["CustomerVpcRegion"] as? String {
            self.customerVpcRegion = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ProbeTargets"] as? [Any?] {
            var tmp : [CreateWorkspaceRequest.ProbeTargets] = []
            for v in value {
                if v != nil {
                    var model = CreateWorkspaceRequest.ProbeTargets()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.probeTargets = tmp
        }
        if let value = dict["SecurityGroupHintIds"] as? [String] {
            self.securityGroupHintIds = value
        }
        if let value = dict["TestSubnetMode"] as? String {
            self.testSubnetMode = value
        }
    }
}

public class CreateWorkspaceShrinkRequest : Tea.TeaModel {
    public var clientToken: String?

    public var customerVSwitchIdsShrink: String?

    public var customerVpcId: String?

    public var customerVpcRegion: String?

    public var description_: String?

    public var name: String?

    public var probeTargetsShrink: String?

    public var securityGroupHintIdsShrink: String?

    public var testSubnetMode: String?

    public override init() {
        super.init()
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
        if self.customerVSwitchIdsShrink != nil {
            map["CustomerVSwitchIds"] = self.customerVSwitchIdsShrink!
        }
        if self.customerVpcId != nil {
            map["CustomerVpcId"] = self.customerVpcId!
        }
        if self.customerVpcRegion != nil {
            map["CustomerVpcRegion"] = self.customerVpcRegion!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.probeTargetsShrink != nil {
            map["ProbeTargets"] = self.probeTargetsShrink!
        }
        if self.securityGroupHintIdsShrink != nil {
            map["SecurityGroupHintIds"] = self.securityGroupHintIdsShrink!
        }
        if self.testSubnetMode != nil {
            map["TestSubnetMode"] = self.testSubnetMode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["CustomerVSwitchIds"] as? String {
            self.customerVSwitchIdsShrink = value
        }
        if let value = dict["CustomerVpcId"] as? String {
            self.customerVpcId = value
        }
        if let value = dict["CustomerVpcRegion"] as? String {
            self.customerVpcRegion = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["ProbeTargets"] as? String {
            self.probeTargetsShrink = value
        }
        if let value = dict["SecurityGroupHintIds"] as? String {
            self.securityGroupHintIdsShrink = value
        }
        if let value = dict["TestSubnetMode"] as? String {
            self.testSubnetMode = value
        }
    }
}

public class CreateWorkspaceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class TestNetwork : Tea.TeaModel {
            public class AffectedTasks : Tea.TeaModel {
                public var name: String?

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
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.taskId != nil {
                        map["TaskId"] = self.taskId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["TaskId"] as? String {
                        self.taskId = value
                    }
                }
            }
            public class ProbeTargets : Tea.TeaModel {
                public class LatestAttempt : Tea.TeaModel {
                    public var code: String?

                    public var finishedAt: String?

                    public var historical: Bool?

                    public var operationId: String?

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
                        if self.code != nil {
                            map["Code"] = self.code!
                        }
                        if self.finishedAt != nil {
                            map["FinishedAt"] = self.finishedAt!
                        }
                        if self.historical != nil {
                            map["Historical"] = self.historical!
                        }
                        if self.operationId != nil {
                            map["OperationId"] = self.operationId!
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
                        if let value = dict["Code"] as? String {
                            self.code = value
                        }
                        if let value = dict["FinishedAt"] as? String {
                            self.finishedAt = value
                        }
                        if let value = dict["Historical"] as? Bool {
                            self.historical = value
                        }
                        if let value = dict["OperationId"] as? String {
                            self.operationId = value
                        }
                        if let value = dict["StartedAt"] as? String {
                            self.startedAt = value
                        }
                        if let value = dict["Status"] as? String {
                            self.status = value
                        }
                    }
                }
                public var address: String?

                public var latestAttempt: CreateWorkspaceResponseBody.Data.TestNetwork.ProbeTargets.LatestAttempt?

                public var port: Int64?

                public var targetId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.latestAttempt?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.address != nil {
                        map["Address"] = self.address!
                    }
                    if self.latestAttempt != nil {
                        map["LatestAttempt"] = self.latestAttempt?.toMap()
                    }
                    if self.port != nil {
                        map["Port"] = self.port!
                    }
                    if self.targetId != nil {
                        map["TargetId"] = self.targetId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Address"] as? String {
                        self.address = value
                    }
                    if let value = dict["LatestAttempt"] as? [String: Any?] {
                        var model = CreateWorkspaceResponseBody.Data.TestNetwork.ProbeTargets.LatestAttempt()
                        model.fromMap(value)
                        self.latestAttempt = model
                    }
                    if let value = dict["Port"] as? Int64 {
                        self.port = value
                    }
                    if let value = dict["TargetId"] as? String {
                        self.targetId = value
                    }
                }
            }
            public class Switches : Tea.TeaModel {
                public var cidr: String?

                public var id: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.cidr != nil {
                        map["Cidr"] = self.cidr!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Cidr"] as? String {
                        self.cidr = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                }
            }
            public var affectedTasks: [CreateWorkspaceResponseBody.Data.TestNetwork.AffectedTasks]?

            public var mode: String?

            public var probeTargets: [CreateWorkspaceResponseBody.Data.TestNetwork.ProbeTargets]?

            public var readySwitchIds: [String]?

            public var revision: Int64?

            public var routeError: String?

            public var routeRevision: Int64?

            public var routeState: String?

            public var securityGroupIds: [String]?

            public var switches: [CreateWorkspaceResponseBody.Data.TestNetwork.Switches]?

            public var verifiedRouteRevision: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.affectedTasks != nil {
                    var tmp : [Any] = []
                    for k in self.affectedTasks! {
                        tmp.append(k.toMap())
                    }
                    map["AffectedTasks"] = tmp
                }
                if self.mode != nil {
                    map["Mode"] = self.mode!
                }
                if self.probeTargets != nil {
                    var tmp : [Any] = []
                    for k in self.probeTargets! {
                        tmp.append(k.toMap())
                    }
                    map["ProbeTargets"] = tmp
                }
                if self.readySwitchIds != nil {
                    map["ReadySwitchIds"] = self.readySwitchIds!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.routeError != nil {
                    map["RouteError"] = self.routeError!
                }
                if self.routeRevision != nil {
                    map["RouteRevision"] = self.routeRevision!
                }
                if self.routeState != nil {
                    map["RouteState"] = self.routeState!
                }
                if self.securityGroupIds != nil {
                    map["SecurityGroupIds"] = self.securityGroupIds!
                }
                if self.switches != nil {
                    var tmp : [Any] = []
                    for k in self.switches! {
                        tmp.append(k.toMap())
                    }
                    map["Switches"] = tmp
                }
                if self.verifiedRouteRevision != nil {
                    map["VerifiedRouteRevision"] = self.verifiedRouteRevision!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AffectedTasks"] as? [Any?] {
                    var tmp : [CreateWorkspaceResponseBody.Data.TestNetwork.AffectedTasks] = []
                    for v in value {
                        if v != nil {
                            var model = CreateWorkspaceResponseBody.Data.TestNetwork.AffectedTasks()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.affectedTasks = tmp
                }
                if let value = dict["Mode"] as? String {
                    self.mode = value
                }
                if let value = dict["ProbeTargets"] as? [Any?] {
                    var tmp : [CreateWorkspaceResponseBody.Data.TestNetwork.ProbeTargets] = []
                    for v in value {
                        if v != nil {
                            var model = CreateWorkspaceResponseBody.Data.TestNetwork.ProbeTargets()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.probeTargets = tmp
                }
                if let value = dict["ReadySwitchIds"] as? [String] {
                    self.readySwitchIds = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["RouteError"] as? String {
                    self.routeError = value
                }
                if let value = dict["RouteRevision"] as? Int64 {
                    self.routeRevision = value
                }
                if let value = dict["RouteState"] as? String {
                    self.routeState = value
                }
                if let value = dict["SecurityGroupIds"] as? [String] {
                    self.securityGroupIds = value
                }
                if let value = dict["Switches"] as? [Any?] {
                    var tmp : [CreateWorkspaceResponseBody.Data.TestNetwork.Switches] = []
                    for v in value {
                        if v != nil {
                            var model = CreateWorkspaceResponseBody.Data.TestNetwork.Switches()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.switches = tmp
                }
                if let value = dict["VerifiedRouteRevision"] as? Int64 {
                    self.verifiedRouteRevision = value
                }
            }
        }
        public var customerVpcId: String?

        public var customerVpcRegion: String?

        public var description_: String?

        public var name: String?

        public var regionId: String?

        public var runtimeStatus: String?

        public var testNetwork: CreateWorkspaceResponseBody.Data.TestNetwork?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.testNetwork?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.customerVpcId != nil {
                map["CustomerVpcId"] = self.customerVpcId!
            }
            if self.customerVpcRegion != nil {
                map["CustomerVpcRegion"] = self.customerVpcRegion!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.runtimeStatus != nil {
                map["RuntimeStatus"] = self.runtimeStatus!
            }
            if self.testNetwork != nil {
                map["TestNetwork"] = self.testNetwork?.toMap()
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CustomerVpcId"] as? String {
                self.customerVpcId = value
            }
            if let value = dict["CustomerVpcRegion"] as? String {
                self.customerVpcRegion = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["RuntimeStatus"] as? String {
                self.runtimeStatus = value
            }
            if let value = dict["TestNetwork"] as? [String: Any?] {
                var model = CreateWorkspaceResponseBody.Data.TestNetwork()
                model.fromMap(value)
                self.testNetwork = model
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var data: CreateWorkspaceResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CreateWorkspaceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CreateWorkspaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateWorkspaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CreateWorkspaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteSessionRequest : Tea.TeaModel {
    public var expectedLifecycleETag: String?

    public var sessionId: String?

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
        if self.expectedLifecycleETag != nil {
            map["ExpectedLifecycleETag"] = self.expectedLifecycleETag!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpectedLifecycleETag"] as? String {
            self.expectedLifecycleETag = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class DeleteSessionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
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
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
        }
    }
    public var data: DeleteSessionResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = DeleteSessionResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class DeleteSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = DeleteSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetKnowledgeFileRequest : Tea.TeaModel {
    public var fileId: String?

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
        if self.fileId != nil {
            map["FileId"] = self.fileId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FileId"] as? String {
            self.fileId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetKnowledgeFileResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var digest: String?

        public var fileId: String?

        public var knowledgeBaseId: String?

        public var name: String?

        public var parseStatus: String?

        public var relativePath: String?

        public var sizeBytes: Int64?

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
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.fileId != nil {
                map["FileId"] = self.fileId!
            }
            if self.knowledgeBaseId != nil {
                map["KnowledgeBaseId"] = self.knowledgeBaseId!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.parseStatus != nil {
                map["ParseStatus"] = self.parseStatus!
            }
            if self.relativePath != nil {
                map["RelativePath"] = self.relativePath!
            }
            if self.sizeBytes != nil {
                map["SizeBytes"] = self.sizeBytes!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["FileId"] as? String {
                self.fileId = value
            }
            if let value = dict["KnowledgeBaseId"] as? String {
                self.knowledgeBaseId = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["ParseStatus"] as? String {
                self.parseStatus = value
            }
            if let value = dict["RelativePath"] as? String {
                self.relativePath = value
            }
            if let value = dict["SizeBytes"] as? Int64 {
                self.sizeBytes = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var data: GetKnowledgeFileResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetKnowledgeFileResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetKnowledgeFileResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetKnowledgeFileResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetKnowledgeFileResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetReportRequest : Tea.TeaModel {
    public class TaskRef : Tea.TeaModel {
        public var businessTaskId: String?

        public var conversationId: String?

        public var id: String?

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
            if self.businessTaskId != nil {
                map["BusinessTaskId"] = self.businessTaskId!
            }
            if self.conversationId != nil {
                map["ConversationId"] = self.conversationId!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BusinessTaskId"] as? String {
                self.businessTaskId = value
            }
            if let value = dict["ConversationId"] as? String {
                self.conversationId = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var reportId: String?

    public var revision: Int64?

    public var taskRef: GetReportRequest.TaskRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.taskRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.reportId != nil {
            map["ReportId"] = self.reportId!
        }
        if self.revision != nil {
            map["Revision"] = self.revision!
        }
        if self.taskRef != nil {
            map["TaskRef"] = self.taskRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ReportId"] as? String {
            self.reportId = value
        }
        if let value = dict["Revision"] as? Int64 {
            self.revision = value
        }
        if let value = dict["TaskRef"] as? [String: Any?] {
            var model = GetReportRequest.TaskRef()
            model.fromMap(value)
            self.taskRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetReportShrinkRequest : Tea.TeaModel {
    public var reportId: String?

    public var revision: Int64?

    public var taskRefShrink: String?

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
        if self.reportId != nil {
            map["ReportId"] = self.reportId!
        }
        if self.revision != nil {
            map["Revision"] = self.revision!
        }
        if self.taskRefShrink != nil {
            map["TaskRef"] = self.taskRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ReportId"] as? String {
            self.reportId = value
        }
        if let value = dict["Revision"] as? Int64 {
            self.revision = value
        }
        if let value = dict["TaskRef"] as? String {
            self.taskRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetReportResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class TaskRef : Tea.TeaModel {
            public var businessTaskId: String?

            public var conversationId: String?

            public var id: String?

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
                if self.businessTaskId != nil {
                    map["BusinessTaskId"] = self.businessTaskId!
                }
                if self.conversationId != nil {
                    map["ConversationId"] = self.conversationId!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BusinessTaskId"] as? String {
                    self.businessTaskId = value
                }
                if let value = dict["ConversationId"] as? String {
                    self.conversationId = value
                }
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var availability: String?

        public var digest: String?

        public var payload: [String: Any]?

        public var publishedAt: String?

        public var reasonCode: String?

        public var reportId: String?

        public var reportType: String?

        public var revision: Int64?

        public var schemaVersion: Int64?

        public var taskRef: GetReportResponseBody.Data.TaskRef?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.taskRef?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.availability != nil {
                map["Availability"] = self.availability!
            }
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.payload != nil {
                map["Payload"] = self.payload!
            }
            if self.publishedAt != nil {
                map["PublishedAt"] = self.publishedAt!
            }
            if self.reasonCode != nil {
                map["ReasonCode"] = self.reasonCode!
            }
            if self.reportId != nil {
                map["ReportId"] = self.reportId!
            }
            if self.reportType != nil {
                map["ReportType"] = self.reportType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.schemaVersion != nil {
                map["SchemaVersion"] = self.schemaVersion!
            }
            if self.taskRef != nil {
                map["TaskRef"] = self.taskRef?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Availability"] as? String {
                self.availability = value
            }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Payload"] as? [String: Any] {
                self.payload = value
            }
            if let value = dict["PublishedAt"] as? String {
                self.publishedAt = value
            }
            if let value = dict["ReasonCode"] as? String {
                self.reasonCode = value
            }
            if let value = dict["ReportId"] as? String {
                self.reportId = value
            }
            if let value = dict["ReportType"] as? String {
                self.reportType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
            if let value = dict["SchemaVersion"] as? Int64 {
                self.schemaVersion = value
            }
            if let value = dict["TaskRef"] as? [String: Any?] {
                var model = GetReportResponseBody.Data.TaskRef()
                model.fromMap(value)
                self.taskRef = model
            }
        }
    }
    public var data: GetReportResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetReportResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetReportResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetReportResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetReportResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSessionRequest : Tea.TeaModel {
    public var messageLimit: Int32?

    public var runId: String?

    public var sessionId: String?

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
        if self.messageLimit != nil {
            map["MessageLimit"] = self.messageLimit!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MessageLimit"] as? Int32 {
            self.messageLimit = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetSessionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Capabilities : Tea.TeaModel {
            public class ObjectTypes : Tea.TeaModel {
                public var objectType: String?

                public var supportsCaseGeneration: Bool?

                public var supportsConversationTesting: Bool?

                public var supportsStructuredTesting: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.objectType != nil {
                        map["ObjectType"] = self.objectType!
                    }
                    if self.supportsCaseGeneration != nil {
                        map["SupportsCaseGeneration"] = self.supportsCaseGeneration!
                    }
                    if self.supportsConversationTesting != nil {
                        map["SupportsConversationTesting"] = self.supportsConversationTesting!
                    }
                    if self.supportsStructuredTesting != nil {
                        map["SupportsStructuredTesting"] = self.supportsStructuredTesting!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ObjectType"] as? String {
                        self.objectType = value
                    }
                    if let value = dict["SupportsCaseGeneration"] as? Bool {
                        self.supportsCaseGeneration = value
                    }
                    if let value = dict["SupportsConversationTesting"] as? Bool {
                        self.supportsConversationTesting = value
                    }
                    if let value = dict["SupportsStructuredTesting"] as? Bool {
                        self.supportsStructuredTesting = value
                    }
                }
            }
            public var actions: [String]?

            public var objectTypes: [GetSessionResponseBody.Data.Capabilities.ObjectTypes]?

            public var protocolVersion: String?

            public var runtimeInputVersion: Int64?

            public var supportsEventResume: Bool?

            public var uploadPurposes: [String]?

            public override init() {
                super.init()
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
                if self.objectTypes != nil {
                    var tmp : [Any] = []
                    for k in self.objectTypes! {
                        tmp.append(k.toMap())
                    }
                    map["ObjectTypes"] = tmp
                }
                if self.protocolVersion != nil {
                    map["ProtocolVersion"] = self.protocolVersion!
                }
                if self.runtimeInputVersion != nil {
                    map["RuntimeInputVersion"] = self.runtimeInputVersion!
                }
                if self.supportsEventResume != nil {
                    map["SupportsEventResume"] = self.supportsEventResume!
                }
                if self.uploadPurposes != nil {
                    map["UploadPurposes"] = self.uploadPurposes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Actions"] as? [String] {
                    self.actions = value
                }
                if let value = dict["ObjectTypes"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.Capabilities.ObjectTypes] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.Capabilities.ObjectTypes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.objectTypes = tmp
                }
                if let value = dict["ProtocolVersion"] as? String {
                    self.protocolVersion = value
                }
                if let value = dict["RuntimeInputVersion"] as? Int64 {
                    self.runtimeInputVersion = value
                }
                if let value = dict["SupportsEventResume"] as? Bool {
                    self.supportsEventResume = value
                }
                if let value = dict["UploadPurposes"] as? [String] {
                    self.uploadPurposes = value
                }
            }
        }
        public class Messages : Tea.TeaModel {
            public class RuntimeInput : Tea.TeaModel {
                public var inputId: String?

                public var ordinal: Int64?

                public var reply: String?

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
                    if self.inputId != nil {
                        map["InputId"] = self.inputId!
                    }
                    if self.ordinal != nil {
                        map["Ordinal"] = self.ordinal!
                    }
                    if self.reply != nil {
                        map["Reply"] = self.reply!
                    }
                    if self.status != nil {
                        map["Status"] = self.status!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["InputId"] as? String {
                        self.inputId = value
                    }
                    if let value = dict["Ordinal"] as? Int64 {
                        self.ordinal = value
                    }
                    if let value = dict["Reply"] as? String {
                        self.reply = value
                    }
                    if let value = dict["Status"] as? String {
                        self.status = value
                    }
                }
            }
            public var createdAt: String?

            public var messageId: String?

            public var role: String?

            public var runId: String?

            public var runtimeInput: GetSessionResponseBody.Data.Messages.RuntimeInput?

            public var text: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.runtimeInput?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.createdAt != nil {
                    map["CreatedAt"] = self.createdAt!
                }
                if self.messageId != nil {
                    map["MessageId"] = self.messageId!
                }
                if self.role != nil {
                    map["Role"] = self.role!
                }
                if self.runId != nil {
                    map["RunId"] = self.runId!
                }
                if self.runtimeInput != nil {
                    map["RuntimeInput"] = self.runtimeInput?.toMap()
                }
                if self.text != nil {
                    map["Text"] = self.text!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CreatedAt"] as? String {
                    self.createdAt = value
                }
                if let value = dict["MessageId"] as? String {
                    self.messageId = value
                }
                if let value = dict["Role"] as? String {
                    self.role = value
                }
                if let value = dict["RunId"] as? String {
                    self.runId = value
                }
                if let value = dict["RuntimeInput"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.Messages.RuntimeInput()
                    model.fromMap(value)
                    self.runtimeInput = model
                }
                if let value = dict["Text"] as? String {
                    self.text = value
                }
            }
        }
        public class PendingInterrupt : Tea.TeaModel {
            public class AuthorizationScope : Tea.TeaModel {
                public var actions: [String]?

                public var environment: String?

                public var modificationAssets: [String]?

                public var roundCount: Int64?

                public var scopeTemplateDigest: String?

                public var targetId: String?

                public override init() {
                    super.init()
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
                    if self.environment != nil {
                        map["Environment"] = self.environment!
                    }
                    if self.modificationAssets != nil {
                        map["ModificationAssets"] = self.modificationAssets!
                    }
                    if self.roundCount != nil {
                        map["RoundCount"] = self.roundCount!
                    }
                    if self.scopeTemplateDigest != nil {
                        map["ScopeTemplateDigest"] = self.scopeTemplateDigest!
                    }
                    if self.targetId != nil {
                        map["TargetId"] = self.targetId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Actions"] as? [String] {
                        self.actions = value
                    }
                    if let value = dict["Environment"] as? String {
                        self.environment = value
                    }
                    if let value = dict["ModificationAssets"] as? [String] {
                        self.modificationAssets = value
                    }
                    if let value = dict["RoundCount"] as? Int64 {
                        self.roundCount = value
                    }
                    if let value = dict["ScopeTemplateDigest"] as? String {
                        self.scopeTemplateDigest = value
                    }
                    if let value = dict["TargetId"] as? String {
                        self.targetId = value
                    }
                }
            }
            public class BusinessTaskRef : Tea.TeaModel {
                public var id: String?

                public var planRevision: Int64?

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
                        map["Id"] = self.id!
                    }
                    if self.planRevision != nil {
                        map["PlanRevision"] = self.planRevision!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["PlanRevision"] as? Int64 {
                        self.planRevision = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public class ExecutionStrategy : Tea.TeaModel {
                public var caseConcurrency: Int64?

                public var timeoutSeconds: Double?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.caseConcurrency != nil {
                        map["CaseConcurrency"] = self.caseConcurrency!
                    }
                    if self.timeoutSeconds != nil {
                        map["TimeoutSeconds"] = self.timeoutSeconds!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CaseConcurrency"] as? Int64 {
                        self.caseConcurrency = value
                    }
                    if let value = dict["TimeoutSeconds"] as? Double {
                        self.timeoutSeconds = value
                    }
                }
            }
            public class TargetTaskRef : Tea.TeaModel {
                public var businessTaskId: String?

                public var id: String?

                public var sessionId: String?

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
                    if self.businessTaskId != nil {
                        map["BusinessTaskId"] = self.businessTaskId!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.sessionId != nil {
                        map["SessionId"] = self.sessionId!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BusinessTaskId"] as? String {
                        self.businessTaskId = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["SessionId"] as? String {
                        self.sessionId = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public var answerSchema: [String: Any]?

            public var authorizationScope: GetSessionResponseBody.Data.PendingInterrupt.AuthorizationScope?

            public var businessTaskRef: GetSessionResponseBody.Data.PendingInterrupt.BusinessTaskRef?

            public var decisionKind: String?

            public var description_: String?

            public var executionStrategy: GetSessionResponseBody.Data.PendingInterrupt.ExecutionStrategy?

            public var expiresAt: String?

            public var interruptId: String?

            public var planRevision: Int64?

            public var scopeDigest: String?

            public var scopeRevision: Int64?

            public var targetTaskRef: GetSessionResponseBody.Data.PendingInterrupt.TargetTaskRef?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.authorizationScope?.validate()
                try self.businessTaskRef?.validate()
                try self.executionStrategy?.validate()
                try self.targetTaskRef?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.answerSchema != nil {
                    map["AnswerSchema"] = self.answerSchema!
                }
                if self.authorizationScope != nil {
                    map["AuthorizationScope"] = self.authorizationScope?.toMap()
                }
                if self.businessTaskRef != nil {
                    map["BusinessTaskRef"] = self.businessTaskRef?.toMap()
                }
                if self.decisionKind != nil {
                    map["DecisionKind"] = self.decisionKind!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.executionStrategy != nil {
                    map["ExecutionStrategy"] = self.executionStrategy?.toMap()
                }
                if self.expiresAt != nil {
                    map["ExpiresAt"] = self.expiresAt!
                }
                if self.interruptId != nil {
                    map["InterruptId"] = self.interruptId!
                }
                if self.planRevision != nil {
                    map["PlanRevision"] = self.planRevision!
                }
                if self.scopeDigest != nil {
                    map["ScopeDigest"] = self.scopeDigest!
                }
                if self.scopeRevision != nil {
                    map["ScopeRevision"] = self.scopeRevision!
                }
                if self.targetTaskRef != nil {
                    map["TargetTaskRef"] = self.targetTaskRef?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AnswerSchema"] as? [String: Any] {
                    self.answerSchema = value
                }
                if let value = dict["AuthorizationScope"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.PendingInterrupt.AuthorizationScope()
                    model.fromMap(value)
                    self.authorizationScope = model
                }
                if let value = dict["BusinessTaskRef"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.PendingInterrupt.BusinessTaskRef()
                    model.fromMap(value)
                    self.businessTaskRef = model
                }
                if let value = dict["DecisionKind"] as? String {
                    self.decisionKind = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["ExecutionStrategy"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.PendingInterrupt.ExecutionStrategy()
                    model.fromMap(value)
                    self.executionStrategy = model
                }
                if let value = dict["ExpiresAt"] as? String {
                    self.expiresAt = value
                }
                if let value = dict["InterruptId"] as? String {
                    self.interruptId = value
                }
                if let value = dict["PlanRevision"] as? Int64 {
                    self.planRevision = value
                }
                if let value = dict["ScopeDigest"] as? String {
                    self.scopeDigest = value
                }
                if let value = dict["ScopeRevision"] as? Int64 {
                    self.scopeRevision = value
                }
                if let value = dict["TargetTaskRef"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.PendingInterrupt.TargetTaskRef()
                    model.fromMap(value)
                    self.targetTaskRef = model
                }
            }
        }
        public class RequestedRun : Tea.TeaModel {
            public class BusinessTaskRefs : Tea.TeaModel {
                public var id: String?

                public var planRevision: Int64?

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
                        map["Id"] = self.id!
                    }
                    if self.planRevision != nil {
                        map["PlanRevision"] = self.planRevision!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["PlanRevision"] as? Int64 {
                        self.planRevision = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public class ResolvedScopes : Tea.TeaModel {
                public class Features : Tea.TeaModel {
                    public class TargetScope : Tea.TeaModel {
                        public class Apis : Tea.TeaModel {
                            public var accessConfigKey: String?

                            public var configId: String?

                            public var documentedOnly: Bool?

                            public var method: String?

                            public var operationId: String?

                            public var path: String?

                            public var targetId: String?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.accessConfigKey != nil {
                                    map["AccessConfigKey"] = self.accessConfigKey!
                                }
                                if self.configId != nil {
                                    map["ConfigId"] = self.configId!
                                }
                                if self.documentedOnly != nil {
                                    map["DocumentedOnly"] = self.documentedOnly!
                                }
                                if self.method != nil {
                                    map["Method"] = self.method!
                                }
                                if self.operationId != nil {
                                    map["OperationId"] = self.operationId!
                                }
                                if self.path != nil {
                                    map["Path"] = self.path!
                                }
                                if self.targetId != nil {
                                    map["TargetId"] = self.targetId!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["AccessConfigKey"] as? String {
                                    self.accessConfigKey = value
                                }
                                if let value = dict["ConfigId"] as? String {
                                    self.configId = value
                                }
                                if let value = dict["DocumentedOnly"] as? Bool {
                                    self.documentedOnly = value
                                }
                                if let value = dict["Method"] as? String {
                                    self.method = value
                                }
                                if let value = dict["OperationId"] as? String {
                                    self.operationId = value
                                }
                                if let value = dict["Path"] as? String {
                                    self.path = value
                                }
                                if let value = dict["TargetId"] as? String {
                                    self.targetId = value
                                }
                            }
                        }
                        public class Scenarios : Tea.TeaModel {
                            public class Operations : Tea.TeaModel {
                                public var accessConfigKey: String?

                                public var configId: String?

                                public var documentedOnly: Bool?

                                public var method: String?

                                public var operationId: String?

                                public var path: String?

                                public var targetId: String?

                                public override init() {
                                    super.init()
                                }

                                public init(_ dict: [String: Any]) {
                                    super.init()
                                    self.fromMap(dict)
                                }

                                public override func validate() throws -> Void {
                                }

                                public override func toMap() -> [String : Any] {
                                    var map = super.toMap()
                                    if self.accessConfigKey != nil {
                                        map["AccessConfigKey"] = self.accessConfigKey!
                                    }
                                    if self.configId != nil {
                                        map["ConfigId"] = self.configId!
                                    }
                                    if self.documentedOnly != nil {
                                        map["DocumentedOnly"] = self.documentedOnly!
                                    }
                                    if self.method != nil {
                                        map["Method"] = self.method!
                                    }
                                    if self.operationId != nil {
                                        map["OperationId"] = self.operationId!
                                    }
                                    if self.path != nil {
                                        map["Path"] = self.path!
                                    }
                                    if self.targetId != nil {
                                        map["TargetId"] = self.targetId!
                                    }
                                    return map
                                }

                                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                    guard let dict else { return }
                                    if let value = dict["AccessConfigKey"] as? String {
                                        self.accessConfigKey = value
                                    }
                                    if let value = dict["ConfigId"] as? String {
                                        self.configId = value
                                    }
                                    if let value = dict["DocumentedOnly"] as? Bool {
                                        self.documentedOnly = value
                                    }
                                    if let value = dict["Method"] as? String {
                                        self.method = value
                                    }
                                    if let value = dict["OperationId"] as? String {
                                        self.operationId = value
                                    }
                                    if let value = dict["Path"] as? String {
                                        self.path = value
                                    }
                                    if let value = dict["TargetId"] as? String {
                                        self.targetId = value
                                    }
                                }
                            }
                            public var constraints: [String]?

                            public var expected: String?

                            public var id: String?

                            public var name: String?

                            public var operations: [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Scenarios.Operations]?

                            public var requiredAssertions: [String]?

                            public override init() {
                                super.init()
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
                                if self.expected != nil {
                                    map["Expected"] = self.expected!
                                }
                                if self.id != nil {
                                    map["Id"] = self.id!
                                }
                                if self.name != nil {
                                    map["Name"] = self.name!
                                }
                                if self.operations != nil {
                                    var tmp : [Any] = []
                                    for k in self.operations! {
                                        tmp.append(k.toMap())
                                    }
                                    map["Operations"] = tmp
                                }
                                if self.requiredAssertions != nil {
                                    map["RequiredAssertions"] = self.requiredAssertions!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["Constraints"] as? [String] {
                                    self.constraints = value
                                }
                                if let value = dict["Expected"] as? String {
                                    self.expected = value
                                }
                                if let value = dict["Id"] as? String {
                                    self.id = value
                                }
                                if let value = dict["Name"] as? String {
                                    self.name = value
                                }
                                if let value = dict["Operations"] as? [Any?] {
                                    var tmp : [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Scenarios.Operations] = []
                                    for v in value {
                                        if v != nil {
                                            var model = GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Scenarios.Operations()
                                            if v != nil {
                                                model.fromMap(v as? [String: Any?])
                                            }
                                            tmp.append(model)
                                        }
                                    }
                                    self.operations = tmp
                                }
                                if let value = dict["RequiredAssertions"] as? [String] {
                                    self.requiredAssertions = value
                                }
                            }
                        }
                        public var apis: [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Apis]?

                        public var configIds: [String]?

                        public var scenarios: [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Scenarios]?

                        public var targetIds: [String]?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.apis != nil {
                                var tmp : [Any] = []
                                for k in self.apis! {
                                    tmp.append(k.toMap())
                                }
                                map["Apis"] = tmp
                            }
                            if self.configIds != nil {
                                map["ConfigIds"] = self.configIds!
                            }
                            if self.scenarios != nil {
                                var tmp : [Any] = []
                                for k in self.scenarios! {
                                    tmp.append(k.toMap())
                                }
                                map["Scenarios"] = tmp
                            }
                            if self.targetIds != nil {
                                map["TargetIds"] = self.targetIds!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Apis"] as? [Any?] {
                                var tmp : [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Apis] = []
                                for v in value {
                                    if v != nil {
                                        var model = GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Apis()
                                        if v != nil {
                                            model.fromMap(v as? [String: Any?])
                                        }
                                        tmp.append(model)
                                    }
                                }
                                self.apis = tmp
                            }
                            if let value = dict["ConfigIds"] as? [String] {
                                self.configIds = value
                            }
                            if let value = dict["Scenarios"] as? [Any?] {
                                var tmp : [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Scenarios] = []
                                for v in value {
                                    if v != nil {
                                        var model = GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope.Scenarios()
                                        if v != nil {
                                            model.fromMap(v as? [String: Any?])
                                        }
                                        tmp.append(model)
                                    }
                                }
                                self.scenarios = tmp
                            }
                            if let value = dict["TargetIds"] as? [String] {
                                self.targetIds = value
                            }
                        }
                    }
                    public var featureId: String?

                    public var moduleId: String?

                    public var moduleName: String?

                    public var name: String?

                    public var revision: Int64?

                    public var targetScope: GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.targetScope?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.featureId != nil {
                            map["FeatureId"] = self.featureId!
                        }
                        if self.moduleId != nil {
                            map["ModuleId"] = self.moduleId!
                        }
                        if self.moduleName != nil {
                            map["ModuleName"] = self.moduleName!
                        }
                        if self.name != nil {
                            map["Name"] = self.name!
                        }
                        if self.revision != nil {
                            map["Revision"] = self.revision!
                        }
                        if self.targetScope != nil {
                            map["TargetScope"] = self.targetScope?.toMap()
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["FeatureId"] as? String {
                            self.featureId = value
                        }
                        if let value = dict["ModuleId"] as? String {
                            self.moduleId = value
                        }
                        if let value = dict["ModuleName"] as? String {
                            self.moduleName = value
                        }
                        if let value = dict["Name"] as? String {
                            self.name = value
                        }
                        if let value = dict["Revision"] as? Int64 {
                            self.revision = value
                        }
                        if let value = dict["TargetScope"] as? [String: Any?] {
                            var model = GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features.TargetScope()
                            model.fromMap(value)
                            self.targetScope = model
                        }
                    }
                }
                public var catalogRevision: Int64?

                public var features: [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features]?

                public var mode: String?

                public var moduleIds: [String]?

                public var objectId: String?

                public var objectType: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.catalogRevision != nil {
                        map["CatalogRevision"] = self.catalogRevision!
                    }
                    if self.features != nil {
                        var tmp : [Any] = []
                        for k in self.features! {
                            tmp.append(k.toMap())
                        }
                        map["Features"] = tmp
                    }
                    if self.mode != nil {
                        map["Mode"] = self.mode!
                    }
                    if self.moduleIds != nil {
                        map["ModuleIds"] = self.moduleIds!
                    }
                    if self.objectId != nil {
                        map["ObjectId"] = self.objectId!
                    }
                    if self.objectType != nil {
                        map["ObjectType"] = self.objectType!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CatalogRevision"] as? Int64 {
                        self.catalogRevision = value
                    }
                    if let value = dict["Features"] as? [Any?] {
                        var tmp : [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features] = []
                        for v in value {
                            if v != nil {
                                var model = GetSessionResponseBody.Data.RequestedRun.ResolvedScopes.Features()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.features = tmp
                    }
                    if let value = dict["Mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["ModuleIds"] as? [String] {
                        self.moduleIds = value
                    }
                    if let value = dict["ObjectId"] as? String {
                        self.objectId = value
                    }
                    if let value = dict["ObjectType"] as? String {
                        self.objectType = value
                    }
                }
            }
            public class TaskRefs : Tea.TeaModel {
                public var businessTaskId: String?

                public var id: String?

                public var sessionId: String?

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
                    if self.businessTaskId != nil {
                        map["BusinessTaskId"] = self.businessTaskId!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.sessionId != nil {
                        map["SessionId"] = self.sessionId!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BusinessTaskId"] as? String {
                        self.businessTaskId = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["SessionId"] as? String {
                        self.sessionId = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public var businessTaskRefs: [GetSessionResponseBody.Data.RequestedRun.BusinessTaskRefs]?

            public var lastSequence: String?

            public var outcome: String?

            public var resolvedScopes: [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes]?

            public var runId: String?

            public var status: String?

            public var taskRefs: [GetSessionResponseBody.Data.RequestedRun.TaskRefs]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.businessTaskRefs != nil {
                    var tmp : [Any] = []
                    for k in self.businessTaskRefs! {
                        tmp.append(k.toMap())
                    }
                    map["BusinessTaskRefs"] = tmp
                }
                if self.lastSequence != nil {
                    map["LastSequence"] = self.lastSequence!
                }
                if self.outcome != nil {
                    map["Outcome"] = self.outcome!
                }
                if self.resolvedScopes != nil {
                    var tmp : [Any] = []
                    for k in self.resolvedScopes! {
                        tmp.append(k.toMap())
                    }
                    map["ResolvedScopes"] = tmp
                }
                if self.runId != nil {
                    map["RunId"] = self.runId!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.taskRefs != nil {
                    var tmp : [Any] = []
                    for k in self.taskRefs! {
                        tmp.append(k.toMap())
                    }
                    map["TaskRefs"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BusinessTaskRefs"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.RequestedRun.BusinessTaskRefs] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.RequestedRun.BusinessTaskRefs()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.businessTaskRefs = tmp
                }
                if let value = dict["LastSequence"] as? String {
                    self.lastSequence = value
                }
                if let value = dict["Outcome"] as? String {
                    self.outcome = value
                }
                if let value = dict["ResolvedScopes"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.RequestedRun.ResolvedScopes] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.RequestedRun.ResolvedScopes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.resolvedScopes = tmp
                }
                if let value = dict["RunId"] as? String {
                    self.runId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["TaskRefs"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.RequestedRun.TaskRefs] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.RequestedRun.TaskRefs()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.taskRefs = tmp
                }
            }
        }
        public class ResourceRefs : Tea.TeaModel {
            public class Attachments : Tea.TeaModel {
                public var uploadId: String?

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
                    if self.uploadId != nil {
                        map["UploadId"] = self.uploadId!
                    }
                    if self.usage != nil {
                        map["Usage"] = self.usage!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["UploadId"] as? String {
                        self.uploadId = value
                    }
                    if let value = dict["Usage"] as? String {
                        self.usage = value
                    }
                }
            }
            public class KnowledgeRefs : Tea.TeaModel {
                public var directoryPath: String?

                public var fileId: String?

                public var knowledgeBaseId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.directoryPath != nil {
                        map["DirectoryPath"] = self.directoryPath!
                    }
                    if self.fileId != nil {
                        map["FileId"] = self.fileId!
                    }
                    if self.knowledgeBaseId != nil {
                        map["KnowledgeBaseId"] = self.knowledgeBaseId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["DirectoryPath"] as? String {
                        self.directoryPath = value
                    }
                    if let value = dict["FileId"] as? String {
                        self.fileId = value
                    }
                    if let value = dict["KnowledgeBaseId"] as? String {
                        self.knowledgeBaseId = value
                    }
                }
            }
            public class TestObjectRefs : Tea.TeaModel {
                public var digest: String?

                public var id: String?

                public var objectType: String?

                public var refType: String?

                public var revision: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.digest != nil {
                        map["Digest"] = self.digest!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.objectType != nil {
                        map["ObjectType"] = self.objectType!
                    }
                    if self.refType != nil {
                        map["RefType"] = self.refType!
                    }
                    if self.revision != nil {
                        map["Revision"] = self.revision!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Digest"] as? String {
                        self.digest = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["ObjectType"] as? String {
                        self.objectType = value
                    }
                    if let value = dict["RefType"] as? String {
                        self.refType = value
                    }
                    if let value = dict["Revision"] as? Int64 {
                        self.revision = value
                    }
                }
            }
            public var attachments: [GetSessionResponseBody.Data.ResourceRefs.Attachments]?

            public var knowledgeRefs: [GetSessionResponseBody.Data.ResourceRefs.KnowledgeRefs]?

            public var testObjectRefs: [GetSessionResponseBody.Data.ResourceRefs.TestObjectRefs]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.attachments != nil {
                    var tmp : [Any] = []
                    for k in self.attachments! {
                        tmp.append(k.toMap())
                    }
                    map["Attachments"] = tmp
                }
                if self.knowledgeRefs != nil {
                    var tmp : [Any] = []
                    for k in self.knowledgeRefs! {
                        tmp.append(k.toMap())
                    }
                    map["KnowledgeRefs"] = tmp
                }
                if self.testObjectRefs != nil {
                    var tmp : [Any] = []
                    for k in self.testObjectRefs! {
                        tmp.append(k.toMap())
                    }
                    map["TestObjectRefs"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Attachments"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.ResourceRefs.Attachments] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.ResourceRefs.Attachments()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.attachments = tmp
                }
                if let value = dict["KnowledgeRefs"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.ResourceRefs.KnowledgeRefs] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.ResourceRefs.KnowledgeRefs()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.knowledgeRefs = tmp
                }
                if let value = dict["TestObjectRefs"] as? [Any?] {
                    var tmp : [GetSessionResponseBody.Data.ResourceRefs.TestObjectRefs] = []
                    for v in value {
                        if v != nil {
                            var model = GetSessionResponseBody.Data.ResourceRefs.TestObjectRefs()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.testObjectRefs = tmp
                }
            }
        }
        public class Tasks : Tea.TeaModel {
            public class BusinessTaskRef : Tea.TeaModel {
                public var businessTaskId: String?

                public var id: String?

                public var sessionId: String?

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
                    if self.businessTaskId != nil {
                        map["BusinessTaskId"] = self.businessTaskId!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.sessionId != nil {
                        map["SessionId"] = self.sessionId!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BusinessTaskId"] as? String {
                        self.businessTaskId = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["SessionId"] as? String {
                        self.sessionId = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public class TaskRef : Tea.TeaModel {
                public var businessTaskId: String?

                public var id: String?

                public var sessionId: String?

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
                    if self.businessTaskId != nil {
                        map["BusinessTaskId"] = self.businessTaskId!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.sessionId != nil {
                        map["SessionId"] = self.sessionId!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BusinessTaskId"] as? String {
                        self.businessTaskId = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["SessionId"] as? String {
                        self.sessionId = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public var businessTaskRef: GetSessionResponseBody.Data.Tasks.BusinessTaskRef?

            public var name: String?

            public var revision: Int64?

            public var stage: String?

            public var taskRef: GetSessionResponseBody.Data.Tasks.TaskRef?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.businessTaskRef?.validate()
                try self.taskRef?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.businessTaskRef != nil {
                    map["BusinessTaskRef"] = self.businessTaskRef?.toMap()
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.stage != nil {
                    map["Stage"] = self.stage!
                }
                if self.taskRef != nil {
                    map["TaskRef"] = self.taskRef?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BusinessTaskRef"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.Tasks.BusinessTaskRef()
                    model.fromMap(value)
                    self.businessTaskRef = model
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["Stage"] as? String {
                    self.stage = value
                }
                if let value = dict["TaskRef"] as? [String: Any?] {
                    var model = GetSessionResponseBody.Data.Tasks.TaskRef()
                    model.fromMap(value)
                    self.taskRef = model
                }
            }
        }
        public var activeRunId: String?

        public var archived: Bool?

        public var archivedAt: String?

        public var capabilities: GetSessionResponseBody.Data.Capabilities?

        public var createdAt: String?

        public var hasMore: Bool?

        public var lastSequence: String?

        public var latestRunId: String?

        public var lifecycleETag: String?

        public var messages: [GetSessionResponseBody.Data.Messages]?

        public var modelTier: String?

        public var nextToken: String?

        public var pendingInterrupt: GetSessionResponseBody.Data.PendingInterrupt?

        public var requestedRun: GetSessionResponseBody.Data.RequestedRun?

        public var resourceRefs: GetSessionResponseBody.Data.ResourceRefs?

        public var revision: Int64?

        public var sessionId: String?

        public var tasks: [GetSessionResponseBody.Data.Tasks]?

        public var thinkingOption: String?

        public var title: String?

        public var updatedAt: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.capabilities?.validate()
            try self.pendingInterrupt?.validate()
            try self.requestedRun?.validate()
            try self.resourceRefs?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.activeRunId != nil {
                map["ActiveRunId"] = self.activeRunId!
            }
            if self.archived != nil {
                map["Archived"] = self.archived!
            }
            if self.archivedAt != nil {
                map["ArchivedAt"] = self.archivedAt!
            }
            if self.capabilities != nil {
                map["Capabilities"] = self.capabilities?.toMap()
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
            if self.lastSequence != nil {
                map["LastSequence"] = self.lastSequence!
            }
            if self.latestRunId != nil {
                map["LatestRunId"] = self.latestRunId!
            }
            if self.lifecycleETag != nil {
                map["LifecycleETag"] = self.lifecycleETag!
            }
            if self.messages != nil {
                var tmp : [Any] = []
                for k in self.messages! {
                    tmp.append(k.toMap())
                }
                map["Messages"] = tmp
            }
            if self.modelTier != nil {
                map["ModelTier"] = self.modelTier!
            }
            if self.nextToken != nil {
                map["NextToken"] = self.nextToken!
            }
            if self.pendingInterrupt != nil {
                map["PendingInterrupt"] = self.pendingInterrupt?.toMap()
            }
            if self.requestedRun != nil {
                map["RequestedRun"] = self.requestedRun?.toMap()
            }
            if self.resourceRefs != nil {
                map["ResourceRefs"] = self.resourceRefs?.toMap()
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.tasks != nil {
                var tmp : [Any] = []
                for k in self.tasks! {
                    tmp.append(k.toMap())
                }
                map["Tasks"] = tmp
            }
            if self.thinkingOption != nil {
                map["ThinkingOption"] = self.thinkingOption!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            if self.updatedAt != nil {
                map["UpdatedAt"] = self.updatedAt!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ActiveRunId"] as? String {
                self.activeRunId = value
            }
            if let value = dict["Archived"] as? Bool {
                self.archived = value
            }
            if let value = dict["ArchivedAt"] as? String {
                self.archivedAt = value
            }
            if let value = dict["Capabilities"] as? [String: Any?] {
                var model = GetSessionResponseBody.Data.Capabilities()
                model.fromMap(value)
                self.capabilities = model
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["LastSequence"] as? String {
                self.lastSequence = value
            }
            if let value = dict["LatestRunId"] as? String {
                self.latestRunId = value
            }
            if let value = dict["LifecycleETag"] as? String {
                self.lifecycleETag = value
            }
            if let value = dict["Messages"] as? [Any?] {
                var tmp : [GetSessionResponseBody.Data.Messages] = []
                for v in value {
                    if v != nil {
                        var model = GetSessionResponseBody.Data.Messages()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.messages = tmp
            }
            if let value = dict["ModelTier"] as? String {
                self.modelTier = value
            }
            if let value = dict["NextToken"] as? String {
                self.nextToken = value
            }
            if let value = dict["PendingInterrupt"] as? [String: Any?] {
                var model = GetSessionResponseBody.Data.PendingInterrupt()
                model.fromMap(value)
                self.pendingInterrupt = model
            }
            if let value = dict["RequestedRun"] as? [String: Any?] {
                var model = GetSessionResponseBody.Data.RequestedRun()
                model.fromMap(value)
                self.requestedRun = model
            }
            if let value = dict["ResourceRefs"] as? [String: Any?] {
                var model = GetSessionResponseBody.Data.ResourceRefs()
                model.fromMap(value)
                self.resourceRefs = model
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["Tasks"] as? [Any?] {
                var tmp : [GetSessionResponseBody.Data.Tasks] = []
                for v in value {
                    if v != nil {
                        var model = GetSessionResponseBody.Data.Tasks()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tasks = tmp
            }
            if let value = dict["ThinkingOption"] as? String {
                self.thinkingOption = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
            if let value = dict["UpdatedAt"] as? String {
                self.updatedAt = value
            }
        }
    }
    public var data: GetSessionResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetSessionResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSessionRunEventStreamRequest : Tea.TeaModel {
    public var afterSequence: String?

    public var runId: String?

    public var sessionId: String?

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
        if self.afterSequence != nil {
            map["AfterSequence"] = self.afterSequence!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AfterSequence"] as? String {
            self.afterSequence = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetSessionRunEventStreamResponseBody : Tea.TeaModel {
    public class Event : Tea.TeaModel {
        public class Messages : Tea.TeaModel {
            public class Metadata : Tea.TeaModel {
                public class RuntimeInput : Tea.TeaModel {
                    public var inputId: String?

                    public var ordinal: Int64?

                    public var reply: String?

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
                        if self.inputId != nil {
                            map["inputId"] = self.inputId!
                        }
                        if self.ordinal != nil {
                            map["ordinal"] = self.ordinal!
                        }
                        if self.reply != nil {
                            map["reply"] = self.reply!
                        }
                        if self.status != nil {
                            map["status"] = self.status!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["inputId"] as? String {
                            self.inputId = value
                        }
                        if let value = dict["ordinal"] as? Int64 {
                            self.ordinal = value
                        }
                        if let value = dict["reply"] as? String {
                            self.reply = value
                        }
                        if let value = dict["status"] as? String {
                            self.status = value
                        }
                    }
                }
                public var runtimeInput: GetSessionRunEventStreamResponseBody.Event.Messages.Metadata.RuntimeInput?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.runtimeInput?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.runtimeInput != nil {
                        map["runtimeInput"] = self.runtimeInput?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["runtimeInput"] as? [String: Any?] {
                        var model = GetSessionRunEventStreamResponseBody.Event.Messages.Metadata.RuntimeInput()
                        model.fromMap(value)
                        self.runtimeInput = model
                    }
                }
            }
            public var content: String?

            public var id: String?

            public var metadata: GetSessionRunEventStreamResponseBody.Event.Messages.Metadata?

            public var role: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.metadata?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.content != nil {
                    map["content"] = self.content!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.metadata != nil {
                    map["metadata"] = self.metadata?.toMap()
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
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["metadata"] as? [String: Any?] {
                    var model = GetSessionRunEventStreamResponseBody.Event.Messages.Metadata()
                    model.fromMap(value)
                    self.metadata = model
                }
                if let value = dict["role"] as? String {
                    self.role = value
                }
            }
        }
        public class Outcome : Tea.TeaModel {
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
        public class Snapshot : Tea.TeaModel {
            public class PendingInterrupt : Tea.TeaModel {
                public class AuthorizationScope : Tea.TeaModel {
                    public var actions: [String]?

                    public var environment: String?

                    public var modificationAssets: [String]?

                    public var roundCount: Int64?

                    public var scopeTemplateDigest: String?

                    public var targetId: String?

                    public override init() {
                        super.init()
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
                        if self.environment != nil {
                            map["Environment"] = self.environment!
                        }
                        if self.modificationAssets != nil {
                            map["ModificationAssets"] = self.modificationAssets!
                        }
                        if self.roundCount != nil {
                            map["RoundCount"] = self.roundCount!
                        }
                        if self.scopeTemplateDigest != nil {
                            map["ScopeTemplateDigest"] = self.scopeTemplateDigest!
                        }
                        if self.targetId != nil {
                            map["TargetId"] = self.targetId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Actions"] as? [String] {
                            self.actions = value
                        }
                        if let value = dict["Environment"] as? String {
                            self.environment = value
                        }
                        if let value = dict["ModificationAssets"] as? [String] {
                            self.modificationAssets = value
                        }
                        if let value = dict["RoundCount"] as? Int64 {
                            self.roundCount = value
                        }
                        if let value = dict["ScopeTemplateDigest"] as? String {
                            self.scopeTemplateDigest = value
                        }
                        if let value = dict["TargetId"] as? String {
                            self.targetId = value
                        }
                    }
                }
                public class BusinessTaskRef : Tea.TeaModel {
                    public var id: String?

                    public var planRevision: Int64?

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
                            map["Id"] = self.id!
                        }
                        if self.planRevision != nil {
                            map["PlanRevision"] = self.planRevision!
                        }
                        if self.type != nil {
                            map["Type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["PlanRevision"] as? Int64 {
                            self.planRevision = value
                        }
                        if let value = dict["Type"] as? String {
                            self.type = value
                        }
                    }
                }
                public class ExecutionStrategy : Tea.TeaModel {
                    public var caseConcurrency: Int64?

                    public var timeoutSeconds: Double?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.caseConcurrency != nil {
                            map["CaseConcurrency"] = self.caseConcurrency!
                        }
                        if self.timeoutSeconds != nil {
                            map["TimeoutSeconds"] = self.timeoutSeconds!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CaseConcurrency"] as? Int64 {
                            self.caseConcurrency = value
                        }
                        if let value = dict["TimeoutSeconds"] as? Double {
                            self.timeoutSeconds = value
                        }
                    }
                }
                public class TargetTaskRef : Tea.TeaModel {
                    public var businessTaskId: String?

                    public var id: String?

                    public var sessionId: String?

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
                        if self.businessTaskId != nil {
                            map["BusinessTaskId"] = self.businessTaskId!
                        }
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.sessionId != nil {
                            map["SessionId"] = self.sessionId!
                        }
                        if self.type != nil {
                            map["Type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["BusinessTaskId"] as? String {
                            self.businessTaskId = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["SessionId"] as? String {
                            self.sessionId = value
                        }
                        if let value = dict["Type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var answerSchema: [String: Any]?

                public var authorizationScope: GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.AuthorizationScope?

                public var businessTaskRef: GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.BusinessTaskRef?

                public var decisionKind: String?

                public var description_: String?

                public var executionStrategy: GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.ExecutionStrategy?

                public var expiresAt: String?

                public var interruptId: String?

                public var planRevision: Int64?

                public var scopeDigest: String?

                public var scopeRevision: Int64?

                public var targetTaskRef: GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.TargetTaskRef?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.authorizationScope?.validate()
                    try self.businessTaskRef?.validate()
                    try self.executionStrategy?.validate()
                    try self.targetTaskRef?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.answerSchema != nil {
                        map["AnswerSchema"] = self.answerSchema!
                    }
                    if self.authorizationScope != nil {
                        map["AuthorizationScope"] = self.authorizationScope?.toMap()
                    }
                    if self.businessTaskRef != nil {
                        map["BusinessTaskRef"] = self.businessTaskRef?.toMap()
                    }
                    if self.decisionKind != nil {
                        map["DecisionKind"] = self.decisionKind!
                    }
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.executionStrategy != nil {
                        map["ExecutionStrategy"] = self.executionStrategy?.toMap()
                    }
                    if self.expiresAt != nil {
                        map["ExpiresAt"] = self.expiresAt!
                    }
                    if self.interruptId != nil {
                        map["InterruptId"] = self.interruptId!
                    }
                    if self.planRevision != nil {
                        map["PlanRevision"] = self.planRevision!
                    }
                    if self.scopeDigest != nil {
                        map["ScopeDigest"] = self.scopeDigest!
                    }
                    if self.scopeRevision != nil {
                        map["ScopeRevision"] = self.scopeRevision!
                    }
                    if self.targetTaskRef != nil {
                        map["TargetTaskRef"] = self.targetTaskRef?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AnswerSchema"] as? [String: Any] {
                        self.answerSchema = value
                    }
                    if let value = dict["AuthorizationScope"] as? [String: Any?] {
                        var model = GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.AuthorizationScope()
                        model.fromMap(value)
                        self.authorizationScope = model
                    }
                    if let value = dict["BusinessTaskRef"] as? [String: Any?] {
                        var model = GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.BusinessTaskRef()
                        model.fromMap(value)
                        self.businessTaskRef = model
                    }
                    if let value = dict["DecisionKind"] as? String {
                        self.decisionKind = value
                    }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["ExecutionStrategy"] as? [String: Any?] {
                        var model = GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.ExecutionStrategy()
                        model.fromMap(value)
                        self.executionStrategy = model
                    }
                    if let value = dict["ExpiresAt"] as? String {
                        self.expiresAt = value
                    }
                    if let value = dict["InterruptId"] as? String {
                        self.interruptId = value
                    }
                    if let value = dict["PlanRevision"] as? Int64 {
                        self.planRevision = value
                    }
                    if let value = dict["ScopeDigest"] as? String {
                        self.scopeDigest = value
                    }
                    if let value = dict["ScopeRevision"] as? Int64 {
                        self.scopeRevision = value
                    }
                    if let value = dict["TargetTaskRef"] as? [String: Any?] {
                        var model = GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt.TargetTaskRef()
                        model.fromMap(value)
                        self.targetTaskRef = model
                    }
                }
            }
            public var pendingInterrupt: GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.pendingInterrupt?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.pendingInterrupt != nil {
                    map["PendingInterrupt"] = self.pendingInterrupt?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["PendingInterrupt"] as? [String: Any?] {
                    var model = GetSessionRunEventStreamResponseBody.Event.Snapshot.PendingInterrupt()
                    model.fromMap(value)
                    self.pendingInterrupt = model
                }
            }
        }
        public class Value : Tea.TeaModel {
            public var action: String?

            public override init() {
                super.init()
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
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["action"] as? String {
                    self.action = value
                }
            }
        }
        public var code: String?

        public var delta: String?

        public var message: String?

        public var messageId: String?

        public var messages: [GetSessionRunEventStreamResponseBody.Event.Messages]?

        public var name: String?

        public var outcome: GetSessionRunEventStreamResponseBody.Event.Outcome?

        public var protocolVersion: String?

        public var role: String?

        public var runId: String?

        public var snapshot: GetSessionRunEventStreamResponseBody.Event.Snapshot?

        public var stepName: String?

        public var threadId: String?

        public var type: String?

        public var value: GetSessionRunEventStreamResponseBody.Event.Value?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.outcome?.validate()
            try self.snapshot?.validate()
            try self.value?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.code != nil {
                map["code"] = self.code!
            }
            if self.delta != nil {
                map["delta"] = self.delta!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.messageId != nil {
                map["messageId"] = self.messageId!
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
            if self.outcome != nil {
                map["outcome"] = self.outcome?.toMap()
            }
            if self.protocolVersion != nil {
                map["protocolVersion"] = self.protocolVersion!
            }
            if self.role != nil {
                map["role"] = self.role!
            }
            if self.runId != nil {
                map["runId"] = self.runId!
            }
            if self.snapshot != nil {
                map["snapshot"] = self.snapshot?.toMap()
            }
            if self.stepName != nil {
                map["stepName"] = self.stepName!
            }
            if self.threadId != nil {
                map["threadId"] = self.threadId!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.value != nil {
                map["value"] = self.value?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
            if let value = dict["delta"] as? String {
                self.delta = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["messageId"] as? String {
                self.messageId = value
            }
            if let value = dict["messages"] as? [Any?] {
                var tmp : [GetSessionRunEventStreamResponseBody.Event.Messages] = []
                for v in value {
                    if v != nil {
                        var model = GetSessionRunEventStreamResponseBody.Event.Messages()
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
            if let value = dict["outcome"] as? [String: Any?] {
                var model = GetSessionRunEventStreamResponseBody.Event.Outcome()
                model.fromMap(value)
                self.outcome = model
            }
            if let value = dict["protocolVersion"] as? String {
                self.protocolVersion = value
            }
            if let value = dict["role"] as? String {
                self.role = value
            }
            if let value = dict["runId"] as? String {
                self.runId = value
            }
            if let value = dict["snapshot"] as? [String: Any?] {
                var model = GetSessionRunEventStreamResponseBody.Event.Snapshot()
                model.fromMap(value)
                self.snapshot = model
            }
            if let value = dict["stepName"] as? String {
                self.stepName = value
            }
            if let value = dict["threadId"] as? String {
                self.threadId = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["value"] as? [String: Any?] {
                var model = GetSessionRunEventStreamResponseBody.Event.Value()
                model.fromMap(value)
                self.value = model
            }
        }
    }
    public var event: GetSessionRunEventStreamResponseBody.Event?

    public var protocolVersion: String?

    public var requestId: String?

    public var runId: String?

    public var sequence: String?

    public var sessionId: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.event?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.event != nil {
            map["Event"] = self.event?.toMap()
        }
        if self.protocolVersion != nil {
            map["ProtocolVersion"] = self.protocolVersion!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sequence != nil {
            map["Sequence"] = self.sequence!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Event"] as? [String: Any?] {
            var model = GetSessionRunEventStreamResponseBody.Event()
            model.fromMap(value)
            self.event = model
        }
        if let value = dict["ProtocolVersion"] as? String {
            self.protocolVersion = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["Sequence"] as? String {
            self.sequence = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetSessionRunEventStreamResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSessionRunEventStreamResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSessionRunEventStreamResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTestObjectRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var includeOverviewMetrics: Bool?

    public var testObjectRef: GetTestObjectRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.includeOverviewMetrics != nil {
            map["IncludeOverviewMetrics"] = self.includeOverviewMetrics!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncludeOverviewMetrics"] as? Bool {
            self.includeOverviewMetrics = value
        }
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = GetTestObjectRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTestObjectShrinkRequest : Tea.TeaModel {
    public var includeOverviewMetrics: Bool?

    public var testObjectRefShrink: String?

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
        if self.includeOverviewMetrics != nil {
            map["IncludeOverviewMetrics"] = self.includeOverviewMetrics!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncludeOverviewMetrics"] as? Bool {
            self.includeOverviewMetrics = value
        }
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTestObjectResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class AccessConfigs : Tea.TeaModel {
            public var authType: String?

            public var configId: String?

            public var environment: String?

            public var hasCredentialRefs: Bool?

            public var key: String?

            public var method: String?

            public var name: String?

            public var revision: Int64?

            public var targetId: String?

            public var targetName: String?

            public var targetType: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.authType != nil {
                    map["AuthType"] = self.authType!
                }
                if self.configId != nil {
                    map["ConfigId"] = self.configId!
                }
                if self.environment != nil {
                    map["Environment"] = self.environment!
                }
                if self.hasCredentialRefs != nil {
                    map["HasCredentialRefs"] = self.hasCredentialRefs!
                }
                if self.key != nil {
                    map["Key"] = self.key!
                }
                if self.method != nil {
                    map["Method"] = self.method!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.targetId != nil {
                    map["TargetId"] = self.targetId!
                }
                if self.targetName != nil {
                    map["TargetName"] = self.targetName!
                }
                if self.targetType != nil {
                    map["TargetType"] = self.targetType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AuthType"] as? String {
                    self.authType = value
                }
                if let value = dict["ConfigId"] as? String {
                    self.configId = value
                }
                if let value = dict["Environment"] as? String {
                    self.environment = value
                }
                if let value = dict["HasCredentialRefs"] as? Bool {
                    self.hasCredentialRefs = value
                }
                if let value = dict["Key"] as? String {
                    self.key = value
                }
                if let value = dict["Method"] as? String {
                    self.method = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["TargetId"] as? String {
                    self.targetId = value
                }
                if let value = dict["TargetName"] as? String {
                    self.targetName = value
                }
                if let value = dict["TargetType"] as? String {
                    self.targetType = value
                }
            }
        }
        public class Capabilities : Tea.TeaModel {
            public var objectType: String?

            public var supportsCaseGeneration: Bool?

            public var supportsConversationTesting: Bool?

            public var supportsStructuredTesting: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.objectType != nil {
                    map["ObjectType"] = self.objectType!
                }
                if self.supportsCaseGeneration != nil {
                    map["SupportsCaseGeneration"] = self.supportsCaseGeneration!
                }
                if self.supportsConversationTesting != nil {
                    map["SupportsConversationTesting"] = self.supportsConversationTesting!
                }
                if self.supportsStructuredTesting != nil {
                    map["SupportsStructuredTesting"] = self.supportsStructuredTesting!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ObjectType"] as? String {
                    self.objectType = value
                }
                if let value = dict["SupportsCaseGeneration"] as? Bool {
                    self.supportsCaseGeneration = value
                }
                if let value = dict["SupportsConversationTesting"] as? Bool {
                    self.supportsConversationTesting = value
                }
                if let value = dict["SupportsStructuredTesting"] as? Bool {
                    self.supportsStructuredTesting = value
                }
            }
        }
        public class Coverage : Tea.TeaModel {
            public var covered: Int64?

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
                if self.covered != nil {
                    map["Covered"] = self.covered!
                }
                if self.total != nil {
                    map["Total"] = self.total!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Covered"] as? Int64 {
                    self.covered = value
                }
                if let value = dict["Total"] as? Int64 {
                    self.total = value
                }
            }
        }
        public class ExecutionTargetRef : Tea.TeaModel {
            public var digest: String?

            public var id: String?

            public var objectType: String?

            public var refType: String?

            public var revision: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.digest != nil {
                    map["Digest"] = self.digest!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.objectType != nil {
                    map["ObjectType"] = self.objectType!
                }
                if self.refType != nil {
                    map["RefType"] = self.refType!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Digest"] as? String {
                    self.digest = value
                }
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["ObjectType"] as? String {
                    self.objectType = value
                }
                if let value = dict["RefType"] as? String {
                    self.refType = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
            }
        }
        public class KnowledgeRefs : Tea.TeaModel {
            public var directoryPath: String?

            public var fileId: String?

            public var knowledgeBaseId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.directoryPath != nil {
                    map["DirectoryPath"] = self.directoryPath!
                }
                if self.fileId != nil {
                    map["FileId"] = self.fileId!
                }
                if self.knowledgeBaseId != nil {
                    map["KnowledgeBaseId"] = self.knowledgeBaseId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DirectoryPath"] as? String {
                    self.directoryPath = value
                }
                if let value = dict["FileId"] as? String {
                    self.fileId = value
                }
                if let value = dict["KnowledgeBaseId"] as? String {
                    self.knowledgeBaseId = value
                }
            }
        }
        public class LatestTest : Tea.TeaModel {
            public var caseCount: Int64?

            public var conversationId: String?

            public var executionFailed: Int64?

            public var executionId: String?

            public var failed: Int64?

            public var finishedAt: String?

            public var notEvaluated: Int64?

            public var passed: Int64?

            public var revision: Int64?

            public var taskId: String?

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
                if self.caseCount != nil {
                    map["CaseCount"] = self.caseCount!
                }
                if self.conversationId != nil {
                    map["ConversationId"] = self.conversationId!
                }
                if self.executionFailed != nil {
                    map["ExecutionFailed"] = self.executionFailed!
                }
                if self.executionId != nil {
                    map["ExecutionId"] = self.executionId!
                }
                if self.failed != nil {
                    map["Failed"] = self.failed!
                }
                if self.finishedAt != nil {
                    map["FinishedAt"] = self.finishedAt!
                }
                if self.notEvaluated != nil {
                    map["NotEvaluated"] = self.notEvaluated!
                }
                if self.passed != nil {
                    map["Passed"] = self.passed!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.title != nil {
                    map["Title"] = self.title!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CaseCount"] as? Int64 {
                    self.caseCount = value
                }
                if let value = dict["ConversationId"] as? String {
                    self.conversationId = value
                }
                if let value = dict["ExecutionFailed"] as? Int64 {
                    self.executionFailed = value
                }
                if let value = dict["ExecutionId"] as? String {
                    self.executionId = value
                }
                if let value = dict["Failed"] as? Int64 {
                    self.failed = value
                }
                if let value = dict["FinishedAt"] as? String {
                    self.finishedAt = value
                }
                if let value = dict["NotEvaluated"] as? Int64 {
                    self.notEvaluated = value
                }
                if let value = dict["Passed"] as? Int64 {
                    self.passed = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["Title"] as? String {
                    self.title = value
                }
            }
        }
        public class TestObjectRef : Tea.TeaModel {
            public var digest: String?

            public var id: String?

            public var objectType: String?

            public var refType: String?

            public var revision: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.digest != nil {
                    map["Digest"] = self.digest!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.objectType != nil {
                    map["ObjectType"] = self.objectType!
                }
                if self.refType != nil {
                    map["RefType"] = self.refType!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Digest"] as? String {
                    self.digest = value
                }
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["ObjectType"] as? String {
                    self.objectType = value
                }
                if let value = dict["RefType"] as? String {
                    self.refType = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
            }
        }
        public var accessConfigs: [GetTestObjectResponseBody.Data.AccessConfigs]?

        public var capabilities: GetTestObjectResponseBody.Data.Capabilities?

        public var coverage: GetTestObjectResponseBody.Data.Coverage?

        public var description_: String?

        public var digest: String?

        public var executionTargetRef: GetTestObjectResponseBody.Data.ExecutionTargetRef?

        public var featureCatalogRevision: Int64?

        public var knowledgeRefs: [GetTestObjectResponseBody.Data.KnowledgeRefs]?

        public var latestTest: GetTestObjectResponseBody.Data.LatestTest?

        public var name: String?

        public var revision: String?

        public var testObjectRef: GetTestObjectResponseBody.Data.TestObjectRef?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.capabilities?.validate()
            try self.coverage?.validate()
            try self.executionTargetRef?.validate()
            try self.latestTest?.validate()
            try self.testObjectRef?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessConfigs != nil {
                var tmp : [Any] = []
                for k in self.accessConfigs! {
                    tmp.append(k.toMap())
                }
                map["AccessConfigs"] = tmp
            }
            if self.capabilities != nil {
                map["Capabilities"] = self.capabilities?.toMap()
            }
            if self.coverage != nil {
                map["Coverage"] = self.coverage?.toMap()
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.executionTargetRef != nil {
                map["ExecutionTargetRef"] = self.executionTargetRef?.toMap()
            }
            if self.featureCatalogRevision != nil {
                map["FeatureCatalogRevision"] = self.featureCatalogRevision!
            }
            if self.knowledgeRefs != nil {
                var tmp : [Any] = []
                for k in self.knowledgeRefs! {
                    tmp.append(k.toMap())
                }
                map["KnowledgeRefs"] = tmp
            }
            if self.latestTest != nil {
                map["LatestTest"] = self.latestTest?.toMap()
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.testObjectRef != nil {
                map["TestObjectRef"] = self.testObjectRef?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccessConfigs"] as? [Any?] {
                var tmp : [GetTestObjectResponseBody.Data.AccessConfigs] = []
                for v in value {
                    if v != nil {
                        var model = GetTestObjectResponseBody.Data.AccessConfigs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.accessConfigs = tmp
            }
            if let value = dict["Capabilities"] as? [String: Any?] {
                var model = GetTestObjectResponseBody.Data.Capabilities()
                model.fromMap(value)
                self.capabilities = model
            }
            if let value = dict["Coverage"] as? [String: Any?] {
                var model = GetTestObjectResponseBody.Data.Coverage()
                model.fromMap(value)
                self.coverage = model
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["ExecutionTargetRef"] as? [String: Any?] {
                var model = GetTestObjectResponseBody.Data.ExecutionTargetRef()
                model.fromMap(value)
                self.executionTargetRef = model
            }
            if let value = dict["FeatureCatalogRevision"] as? Int64 {
                self.featureCatalogRevision = value
            }
            if let value = dict["KnowledgeRefs"] as? [Any?] {
                var tmp : [GetTestObjectResponseBody.Data.KnowledgeRefs] = []
                for v in value {
                    if v != nil {
                        var model = GetTestObjectResponseBody.Data.KnowledgeRefs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.knowledgeRefs = tmp
            }
            if let value = dict["LatestTest"] as? [String: Any?] {
                var model = GetTestObjectResponseBody.Data.LatestTest()
                model.fromMap(value)
                self.latestTest = model
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Revision"] as? String {
                self.revision = value
            }
            if let value = dict["TestObjectRef"] as? [String: Any?] {
                var model = GetTestObjectResponseBody.Data.TestObjectRef()
                model.fromMap(value)
                self.testObjectRef = model
            }
        }
    }
    public var data: GetTestObjectResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetTestObjectResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetTestObjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTestObjectResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTestObjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTestObjectCaseRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var caseId: Int64?

    public var caseVersion: Int64?

    public var contentDigest: String?

    public var testObjectRef: GetTestObjectCaseRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.caseId != nil {
            map["CaseId"] = self.caseId!
        }
        if self.caseVersion != nil {
            map["CaseVersion"] = self.caseVersion!
        }
        if self.contentDigest != nil {
            map["ContentDigest"] = self.contentDigest!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CaseId"] as? Int64 {
            self.caseId = value
        }
        if let value = dict["CaseVersion"] as? Int64 {
            self.caseVersion = value
        }
        if let value = dict["ContentDigest"] as? String {
            self.contentDigest = value
        }
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = GetTestObjectCaseRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTestObjectCaseShrinkRequest : Tea.TeaModel {
    public var caseId: Int64?

    public var caseVersion: Int64?

    public var contentDigest: String?

    public var testObjectRefShrink: String?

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
        if self.caseId != nil {
            map["CaseId"] = self.caseId!
        }
        if self.caseVersion != nil {
            map["CaseVersion"] = self.caseVersion!
        }
        if self.contentDigest != nil {
            map["ContentDigest"] = self.contentDigest!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CaseId"] as? Int64 {
            self.caseId = value
        }
        if let value = dict["CaseVersion"] as? Int64 {
            self.caseVersion = value
        }
        if let value = dict["ContentDigest"] as? String {
            self.contentDigest = value
        }
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTestObjectCaseResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class CaseRef : Tea.TeaModel {
            public var caseId: Int64?

            public var caseVersion: Int64?

            public var contentDigest: String?

            public var gitCommit: String?

            public var gitPath: String?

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
                if self.caseId != nil {
                    map["CaseId"] = self.caseId!
                }
                if self.caseVersion != nil {
                    map["CaseVersion"] = self.caseVersion!
                }
                if self.contentDigest != nil {
                    map["ContentDigest"] = self.contentDigest!
                }
                if self.gitCommit != nil {
                    map["GitCommit"] = self.gitCommit!
                }
                if self.gitPath != nil {
                    map["GitPath"] = self.gitPath!
                }
                if self.workspaceId != nil {
                    map["WorkspaceId"] = self.workspaceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CaseId"] as? Int64 {
                    self.caseId = value
                }
                if let value = dict["CaseVersion"] as? Int64 {
                    self.caseVersion = value
                }
                if let value = dict["ContentDigest"] as? String {
                    self.contentDigest = value
                }
                if let value = dict["GitCommit"] as? String {
                    self.gitCommit = value
                }
                if let value = dict["GitPath"] as? String {
                    self.gitPath = value
                }
                if let value = dict["WorkspaceId"] as? String {
                    self.workspaceId = value
                }
            }
        }
        public class Content : Tea.TeaModel {
            public var expect: Any?

            public var input: Any?

            public var parameters: [String: Any]?

            public var scriptRefs: [String]?

            public var steps: [[String: Any]]?

            public var unitTests: [[String: Any]]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.expect != nil {
                    map["Expect"] = self.expect!
                }
                if self.input != nil {
                    map["Input"] = self.input!
                }
                if self.parameters != nil {
                    map["Parameters"] = self.parameters!
                }
                if self.scriptRefs != nil {
                    map["ScriptRefs"] = self.scriptRefs!
                }
                if self.steps != nil {
                    map["Steps"] = self.steps!
                }
                if self.unitTests != nil {
                    map["UnitTests"] = self.unitTests!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Expect"] as? Any {
                    self.expect = value
                }
                if let value = dict["Input"] as? Any {
                    self.input = value
                }
                if let value = dict["Parameters"] as? [String: Any] {
                    self.parameters = value
                }
                if let value = dict["ScriptRefs"] as? [String] {
                    self.scriptRefs = value
                }
                if let value = dict["Steps"] as? [[String: Any]] {
                    self.steps = value
                }
                if let value = dict["UnitTests"] as? [[String: Any]] {
                    self.unitTests = value
                }
            }
        }
        public class DesignFeatures : Tea.TeaModel {
            public var currentModuleId: String?

            public var featureId: String?

            public var relationSource: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.currentModuleId != nil {
                    map["CurrentModuleId"] = self.currentModuleId!
                }
                if self.featureId != nil {
                    map["FeatureId"] = self.featureId!
                }
                if self.relationSource != nil {
                    map["RelationSource"] = self.relationSource!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CurrentModuleId"] as? String {
                    self.currentModuleId = value
                }
                if let value = dict["FeatureId"] as? String {
                    self.featureId = value
                }
                if let value = dict["RelationSource"] as? String {
                    self.relationSource = value
                }
            }
        }
        public var caseRef: GetTestObjectCaseResponseBody.Data.CaseRef?

        public var content: GetTestObjectCaseResponseBody.Data.Content?

        public var description_: String?

        public var designFeatures: [GetTestObjectCaseResponseBody.Data.DesignFeatures]?

        public var enabled: Bool?

        public var name: String?

        public var priority: String?

        public var type: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.caseRef?.validate()
            try self.content?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.caseRef != nil {
                map["CaseRef"] = self.caseRef?.toMap()
            }
            if self.content != nil {
                map["Content"] = self.content?.toMap()
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.designFeatures != nil {
                var tmp : [Any] = []
                for k in self.designFeatures! {
                    tmp.append(k.toMap())
                }
                map["DesignFeatures"] = tmp
            }
            if self.enabled != nil {
                map["Enabled"] = self.enabled!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.priority != nil {
                map["Priority"] = self.priority!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CaseRef"] as? [String: Any?] {
                var model = GetTestObjectCaseResponseBody.Data.CaseRef()
                model.fromMap(value)
                self.caseRef = model
            }
            if let value = dict["Content"] as? [String: Any?] {
                var model = GetTestObjectCaseResponseBody.Data.Content()
                model.fromMap(value)
                self.content = model
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["DesignFeatures"] as? [Any?] {
                var tmp : [GetTestObjectCaseResponseBody.Data.DesignFeatures] = []
                for v in value {
                    if v != nil {
                        var model = GetTestObjectCaseResponseBody.Data.DesignFeatures()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.designFeatures = tmp
            }
            if let value = dict["Enabled"] as? Bool {
                self.enabled = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Priority"] as? String {
                self.priority = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var data: GetTestObjectCaseResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetTestObjectCaseResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetTestObjectCaseResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTestObjectCaseResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTestObjectCaseResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetTestingTaskRequest : Tea.TeaModel {
    public var taskId: String?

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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetTestingTaskResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ReadyScope : Tea.TeaModel {
            public var roundId: String?

            public var scopeDigest: String?

            public var scopeRevision: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.roundId != nil {
                    map["RoundId"] = self.roundId!
                }
                if self.scopeDigest != nil {
                    map["ScopeDigest"] = self.scopeDigest!
                }
                if self.scopeRevision != nil {
                    map["ScopeRevision"] = self.scopeRevision!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["RoundId"] as? String {
                    self.roundId = value
                }
                if let value = dict["ScopeDigest"] as? String {
                    self.scopeDigest = value
                }
                if let value = dict["ScopeRevision"] as? Int64 {
                    self.scopeRevision = value
                }
            }
        }
        public class ReportRefs : Tea.TeaModel {
            public class TaskRef : Tea.TeaModel {
                public var businessTaskId: String?

                public var conversationId: String?

                public var id: String?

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
                    if self.businessTaskId != nil {
                        map["BusinessTaskId"] = self.businessTaskId!
                    }
                    if self.conversationId != nil {
                        map["ConversationId"] = self.conversationId!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.type != nil {
                        map["Type"] = self.type!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BusinessTaskId"] as? String {
                        self.businessTaskId = value
                    }
                    if let value = dict["ConversationId"] as? String {
                        self.conversationId = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["Type"] as? String {
                        self.type = value
                    }
                }
            }
            public var digest: String?

            public var isPrimary: Bool?

            public var planRevision: Int64?

            public var reportId: String?

            public var revision: Int64?

            public var taskRef: GetTestingTaskResponseBody.Data.ReportRefs.TaskRef?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.taskRef?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.digest != nil {
                    map["Digest"] = self.digest!
                }
                if self.isPrimary != nil {
                    map["IsPrimary"] = self.isPrimary!
                }
                if self.planRevision != nil {
                    map["PlanRevision"] = self.planRevision!
                }
                if self.reportId != nil {
                    map["ReportId"] = self.reportId!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.taskRef != nil {
                    map["TaskRef"] = self.taskRef?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Digest"] as? String {
                    self.digest = value
                }
                if let value = dict["IsPrimary"] as? Bool {
                    self.isPrimary = value
                }
                if let value = dict["PlanRevision"] as? Int64 {
                    self.planRevision = value
                }
                if let value = dict["ReportId"] as? String {
                    self.reportId = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["TaskRef"] as? [String: Any?] {
                    var model = GetTestingTaskResponseBody.Data.ReportRefs.TaskRef()
                    model.fromMap(value)
                    self.taskRef = model
                }
            }
        }
        public var cleanupStatus: String?

        public var conversationId: String?

        public var createdAt: String?

        public var evaluationStatus: String?

        public var executionStatus: String?

        public var name: String?

        public var phase: String?

        public var preparationError: [String: Any]?

        public var preparationStatus: String?

        public var readyScope: GetTestingTaskResponseBody.Data.ReadyScope?

        public var reportRefs: [GetTestingTaskResponseBody.Data.ReportRefs]?

        public var requiredInputs: [[String: Any]]?

        public var revision: Int64?

        public var status: String?

        public var targetId: String?

        public var taskId: String?

        public var updatedAt: String?

        public var verdict: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.readyScope?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cleanupStatus != nil {
                map["CleanupStatus"] = self.cleanupStatus!
            }
            if self.conversationId != nil {
                map["ConversationId"] = self.conversationId!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.evaluationStatus != nil {
                map["EvaluationStatus"] = self.evaluationStatus!
            }
            if self.executionStatus != nil {
                map["ExecutionStatus"] = self.executionStatus!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.phase != nil {
                map["Phase"] = self.phase!
            }
            if self.preparationError != nil {
                map["PreparationError"] = self.preparationError!
            }
            if self.preparationStatus != nil {
                map["PreparationStatus"] = self.preparationStatus!
            }
            if self.readyScope != nil {
                map["ReadyScope"] = self.readyScope?.toMap()
            }
            if self.reportRefs != nil {
                var tmp : [Any] = []
                for k in self.reportRefs! {
                    tmp.append(k.toMap())
                }
                map["ReportRefs"] = tmp
            }
            if self.requiredInputs != nil {
                map["RequiredInputs"] = self.requiredInputs!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.targetId != nil {
                map["TargetId"] = self.targetId!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            if self.updatedAt != nil {
                map["UpdatedAt"] = self.updatedAt!
            }
            if self.verdict != nil {
                map["Verdict"] = self.verdict!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CleanupStatus"] as? String {
                self.cleanupStatus = value
            }
            if let value = dict["ConversationId"] as? String {
                self.conversationId = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["EvaluationStatus"] as? String {
                self.evaluationStatus = value
            }
            if let value = dict["ExecutionStatus"] as? String {
                self.executionStatus = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["Phase"] as? String {
                self.phase = value
            }
            if let value = dict["PreparationError"] as? [String: Any] {
                self.preparationError = value
            }
            if let value = dict["PreparationStatus"] as? String {
                self.preparationStatus = value
            }
            if let value = dict["ReadyScope"] as? [String: Any?] {
                var model = GetTestingTaskResponseBody.Data.ReadyScope()
                model.fromMap(value)
                self.readyScope = model
            }
            if let value = dict["ReportRefs"] as? [Any?] {
                var tmp : [GetTestingTaskResponseBody.Data.ReportRefs] = []
                for v in value {
                    if v != nil {
                        var model = GetTestingTaskResponseBody.Data.ReportRefs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.reportRefs = tmp
            }
            if let value = dict["RequiredInputs"] as? [[String: Any]] {
                self.requiredInputs = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["TargetId"] as? String {
                self.targetId = value
            }
            if let value = dict["TaskId"] as? String {
                self.taskId = value
            }
            if let value = dict["UpdatedAt"] as? String {
                self.updatedAt = value
            }
            if let value = dict["Verdict"] as? String {
                self.verdict = value
            }
        }
    }
    public var data: GetTestingTaskResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetTestingTaskResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetTestingTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetTestingTaskResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetTestingTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetWorkspaceRequest : Tea.TeaModel {
    public var refreshRuntime: Bool?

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
        if self.refreshRuntime != nil {
            map["RefreshRuntime"] = self.refreshRuntime!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RefreshRuntime"] as? Bool {
            self.refreshRuntime = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class GetWorkspaceResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Capabilities : Tea.TeaModel {
            public class ObjectTypes : Tea.TeaModel {
                public var objectType: String?

                public var supportsCaseGeneration: Bool?

                public var supportsConversationTesting: Bool?

                public var supportsStructuredTesting: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.objectType != nil {
                        map["ObjectType"] = self.objectType!
                    }
                    if self.supportsCaseGeneration != nil {
                        map["SupportsCaseGeneration"] = self.supportsCaseGeneration!
                    }
                    if self.supportsConversationTesting != nil {
                        map["SupportsConversationTesting"] = self.supportsConversationTesting!
                    }
                    if self.supportsStructuredTesting != nil {
                        map["SupportsStructuredTesting"] = self.supportsStructuredTesting!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ObjectType"] as? String {
                        self.objectType = value
                    }
                    if let value = dict["SupportsCaseGeneration"] as? Bool {
                        self.supportsCaseGeneration = value
                    }
                    if let value = dict["SupportsConversationTesting"] as? Bool {
                        self.supportsConversationTesting = value
                    }
                    if let value = dict["SupportsStructuredTesting"] as? Bool {
                        self.supportsStructuredTesting = value
                    }
                }
            }
            public var actions: [String]?

            public var objectTypes: [GetWorkspaceResponseBody.Data.Capabilities.ObjectTypes]?

            public var protocolVersion: String?

            public var runtimeInputVersion: Int64?

            public var supportsEventResume: Bool?

            public var uploadPurposes: [String]?

            public override init() {
                super.init()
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
                if self.objectTypes != nil {
                    var tmp : [Any] = []
                    for k in self.objectTypes! {
                        tmp.append(k.toMap())
                    }
                    map["ObjectTypes"] = tmp
                }
                if self.protocolVersion != nil {
                    map["ProtocolVersion"] = self.protocolVersion!
                }
                if self.runtimeInputVersion != nil {
                    map["RuntimeInputVersion"] = self.runtimeInputVersion!
                }
                if self.supportsEventResume != nil {
                    map["SupportsEventResume"] = self.supportsEventResume!
                }
                if self.uploadPurposes != nil {
                    map["UploadPurposes"] = self.uploadPurposes!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Actions"] as? [String] {
                    self.actions = value
                }
                if let value = dict["ObjectTypes"] as? [Any?] {
                    var tmp : [GetWorkspaceResponseBody.Data.Capabilities.ObjectTypes] = []
                    for v in value {
                        if v != nil {
                            var model = GetWorkspaceResponseBody.Data.Capabilities.ObjectTypes()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.objectTypes = tmp
                }
                if let value = dict["ProtocolVersion"] as? String {
                    self.protocolVersion = value
                }
                if let value = dict["RuntimeInputVersion"] as? Int64 {
                    self.runtimeInputVersion = value
                }
                if let value = dict["SupportsEventResume"] as? Bool {
                    self.supportsEventResume = value
                }
                if let value = dict["UploadPurposes"] as? [String] {
                    self.uploadPurposes = value
                }
            }
        }
        public class Limits : Tea.TeaModel {
            public var maxInputCharacters: Int64?

            public var maxResponseBytes: Int64?

            public var maxResults: Int64?

            public var streamMaxSeconds: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.maxInputCharacters != nil {
                    map["MaxInputCharacters"] = self.maxInputCharacters!
                }
                if self.maxResponseBytes != nil {
                    map["MaxResponseBytes"] = self.maxResponseBytes!
                }
                if self.maxResults != nil {
                    map["MaxResults"] = self.maxResults!
                }
                if self.streamMaxSeconds != nil {
                    map["StreamMaxSeconds"] = self.streamMaxSeconds!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["MaxInputCharacters"] as? Int64 {
                    self.maxInputCharacters = value
                }
                if let value = dict["MaxResponseBytes"] as? Int64 {
                    self.maxResponseBytes = value
                }
                if let value = dict["MaxResults"] as? Int64 {
                    self.maxResults = value
                }
                if let value = dict["StreamMaxSeconds"] as? Int64 {
                    self.streamMaxSeconds = value
                }
            }
        }
        public class PrivateNetworkSetup : Tea.TeaModel {
            public var sourceCidrs: [String]?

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
                if self.sourceCidrs != nil {
                    map["SourceCidrs"] = self.sourceCidrs!
                }
                if self.state != nil {
                    map["State"] = self.state!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["SourceCidrs"] as? [String] {
                    self.sourceCidrs = value
                }
                if let value = dict["State"] as? String {
                    self.state = value
                }
            }
        }
        public class Provisioning : Tea.TeaModel {
            public class Peering : Tea.TeaModel {
                public class Issue : Tea.TeaModel {
                    public class Conflicts : Tea.TeaModel {
                        public var cidr: String?

                        public var source: String?

                        public var tableId: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.cidr != nil {
                                map["Cidr"] = self.cidr!
                            }
                            if self.source != nil {
                                map["Source"] = self.source!
                            }
                            if self.tableId != nil {
                                map["TableId"] = self.tableId!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Cidr"] as? String {
                                self.cidr = value
                            }
                            if let value = dict["Source"] as? String {
                                self.source = value
                            }
                            if let value = dict["TableId"] as? String {
                                self.tableId = value
                            }
                        }
                    }
                    public var action: String?

                    public var code: String?

                    public var conflicts: [GetWorkspaceResponseBody.Data.Provisioning.Peering.Issue.Conflicts]?

                    public var diagnosticId: String?

                    public var failedAt: String?

                    public var item: String?

                    public var requiredPrefix: Int64?

                    public override init() {
                        super.init()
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
                        if self.code != nil {
                            map["Code"] = self.code!
                        }
                        if self.conflicts != nil {
                            var tmp : [Any] = []
                            for k in self.conflicts! {
                                tmp.append(k.toMap())
                            }
                            map["Conflicts"] = tmp
                        }
                        if self.diagnosticId != nil {
                            map["DiagnosticId"] = self.diagnosticId!
                        }
                        if self.failedAt != nil {
                            map["FailedAt"] = self.failedAt!
                        }
                        if self.item != nil {
                            map["Item"] = self.item!
                        }
                        if self.requiredPrefix != nil {
                            map["RequiredPrefix"] = self.requiredPrefix!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Action"] as? String {
                            self.action = value
                        }
                        if let value = dict["Code"] as? String {
                            self.code = value
                        }
                        if let value = dict["Conflicts"] as? [Any?] {
                            var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Peering.Issue.Conflicts] = []
                            for v in value {
                                if v != nil {
                                    var model = GetWorkspaceResponseBody.Data.Provisioning.Peering.Issue.Conflicts()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.conflicts = tmp
                        }
                        if let value = dict["DiagnosticId"] as? String {
                            self.diagnosticId = value
                        }
                        if let value = dict["FailedAt"] as? String {
                            self.failedAt = value
                        }
                        if let value = dict["Item"] as? String {
                            self.item = value
                        }
                        if let value = dict["RequiredPrefix"] as? Int64 {
                            self.requiredPrefix = value
                        }
                    }
                }
                public class Items : Tea.TeaModel {
                    public class Issue : Tea.TeaModel {
                        public class Conflicts : Tea.TeaModel {
                            public var cidr: String?

                            public var source: String?

                            public var tableId: String?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.cidr != nil {
                                    map["Cidr"] = self.cidr!
                                }
                                if self.source != nil {
                                    map["Source"] = self.source!
                                }
                                if self.tableId != nil {
                                    map["TableId"] = self.tableId!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["Cidr"] as? String {
                                    self.cidr = value
                                }
                                if let value = dict["Source"] as? String {
                                    self.source = value
                                }
                                if let value = dict["TableId"] as? String {
                                    self.tableId = value
                                }
                            }
                        }
                        public var action: String?

                        public var code: String?

                        public var conflicts: [GetWorkspaceResponseBody.Data.Provisioning.Peering.Items.Issue.Conflicts]?

                        public var diagnosticId: String?

                        public var failedAt: String?

                        public var item: String?

                        public var requiredPrefix: Int64?

                        public override init() {
                            super.init()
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
                            if self.code != nil {
                                map["Code"] = self.code!
                            }
                            if self.conflicts != nil {
                                var tmp : [Any] = []
                                for k in self.conflicts! {
                                    tmp.append(k.toMap())
                                }
                                map["Conflicts"] = tmp
                            }
                            if self.diagnosticId != nil {
                                map["DiagnosticId"] = self.diagnosticId!
                            }
                            if self.failedAt != nil {
                                map["FailedAt"] = self.failedAt!
                            }
                            if self.item != nil {
                                map["Item"] = self.item!
                            }
                            if self.requiredPrefix != nil {
                                map["RequiredPrefix"] = self.requiredPrefix!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Action"] as? String {
                                self.action = value
                            }
                            if let value = dict["Code"] as? String {
                                self.code = value
                            }
                            if let value = dict["Conflicts"] as? [Any?] {
                                var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Peering.Items.Issue.Conflicts] = []
                                for v in value {
                                    if v != nil {
                                        var model = GetWorkspaceResponseBody.Data.Provisioning.Peering.Items.Issue.Conflicts()
                                        if v != nil {
                                            model.fromMap(v as? [String: Any?])
                                        }
                                        tmp.append(model)
                                    }
                                }
                                self.conflicts = tmp
                            }
                            if let value = dict["DiagnosticId"] as? String {
                                self.diagnosticId = value
                            }
                            if let value = dict["FailedAt"] as? String {
                                self.failedAt = value
                            }
                            if let value = dict["Item"] as? String {
                                self.item = value
                            }
                            if let value = dict["RequiredPrefix"] as? Int64 {
                                self.requiredPrefix = value
                            }
                        }
                    }
                    public var issue: GetWorkspaceResponseBody.Data.Provisioning.Peering.Items.Issue?

                    public var name: String?

                    public var state: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.issue?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.issue != nil {
                            map["Issue"] = self.issue?.toMap()
                        }
                        if self.name != nil {
                            map["Name"] = self.name!
                        }
                        if self.state != nil {
                            map["State"] = self.state!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Issue"] as? [String: Any?] {
                            var model = GetWorkspaceResponseBody.Data.Provisioning.Peering.Items.Issue()
                            model.fromMap(value)
                            self.issue = model
                        }
                        if let value = dict["Name"] as? String {
                            self.name = value
                        }
                        if let value = dict["State"] as? String {
                            self.state = value
                        }
                    }
                }
                public var blockedBy: String?

                public var detail: String?

                public var issue: GetWorkspaceResponseBody.Data.Provisioning.Peering.Issue?

                public var items: [GetWorkspaceResponseBody.Data.Provisioning.Peering.Items]?

                public var kind: String?

                public var state: String?

                public var verifying: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.issue?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.blockedBy != nil {
                        map["BlockedBy"] = self.blockedBy!
                    }
                    if self.detail != nil {
                        map["Detail"] = self.detail!
                    }
                    if self.issue != nil {
                        map["Issue"] = self.issue?.toMap()
                    }
                    if self.items != nil {
                        var tmp : [Any] = []
                        for k in self.items! {
                            tmp.append(k.toMap())
                        }
                        map["Items"] = tmp
                    }
                    if self.kind != nil {
                        map["Kind"] = self.kind!
                    }
                    if self.state != nil {
                        map["State"] = self.state!
                    }
                    if self.verifying != nil {
                        map["Verifying"] = self.verifying!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BlockedBy"] as? String {
                        self.blockedBy = value
                    }
                    if let value = dict["Detail"] as? String {
                        self.detail = value
                    }
                    if let value = dict["Issue"] as? [String: Any?] {
                        var model = GetWorkspaceResponseBody.Data.Provisioning.Peering.Issue()
                        model.fromMap(value)
                        self.issue = model
                    }
                    if let value = dict["Items"] as? [Any?] {
                        var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Peering.Items] = []
                        for v in value {
                            if v != nil {
                                var model = GetWorkspaceResponseBody.Data.Provisioning.Peering.Items()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.items = tmp
                    }
                    if let value = dict["Kind"] as? String {
                        self.kind = value
                    }
                    if let value = dict["State"] as? String {
                        self.state = value
                    }
                    if let value = dict["Verifying"] as? Bool {
                        self.verifying = value
                    }
                }
            }
            public class Runtime : Tea.TeaModel {
                public var canPrepare: Bool?

                public var confirmedAt: String?

                public var diagnosticId: String?

                public var errorCode: String?

                public var failedOperationId: String?

                public var generation: Int64?

                public var lastStatus: String?

                public var publicEgressIp: String?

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
                    if self.canPrepare != nil {
                        map["CanPrepare"] = self.canPrepare!
                    }
                    if self.confirmedAt != nil {
                        map["ConfirmedAt"] = self.confirmedAt!
                    }
                    if self.diagnosticId != nil {
                        map["DiagnosticId"] = self.diagnosticId!
                    }
                    if self.errorCode != nil {
                        map["ErrorCode"] = self.errorCode!
                    }
                    if self.failedOperationId != nil {
                        map["FailedOperationId"] = self.failedOperationId!
                    }
                    if self.generation != nil {
                        map["Generation"] = self.generation!
                    }
                    if self.lastStatus != nil {
                        map["LastStatus"] = self.lastStatus!
                    }
                    if self.publicEgressIp != nil {
                        map["PublicEgressIp"] = self.publicEgressIp!
                    }
                    if self.state != nil {
                        map["State"] = self.state!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CanPrepare"] as? Bool {
                        self.canPrepare = value
                    }
                    if let value = dict["ConfirmedAt"] as? String {
                        self.confirmedAt = value
                    }
                    if let value = dict["DiagnosticId"] as? String {
                        self.diagnosticId = value
                    }
                    if let value = dict["ErrorCode"] as? String {
                        self.errorCode = value
                    }
                    if let value = dict["FailedOperationId"] as? String {
                        self.failedOperationId = value
                    }
                    if let value = dict["Generation"] as? Int64 {
                        self.generation = value
                    }
                    if let value = dict["LastStatus"] as? String {
                        self.lastStatus = value
                    }
                    if let value = dict["PublicEgressIp"] as? String {
                        self.publicEgressIp = value
                    }
                    if let value = dict["State"] as? String {
                        self.state = value
                    }
                }
            }
            public class Steps : Tea.TeaModel {
                public class Issue : Tea.TeaModel {
                    public class Conflicts : Tea.TeaModel {
                        public var cidr: String?

                        public var source: String?

                        public var tableId: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.cidr != nil {
                                map["Cidr"] = self.cidr!
                            }
                            if self.source != nil {
                                map["Source"] = self.source!
                            }
                            if self.tableId != nil {
                                map["TableId"] = self.tableId!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Cidr"] as? String {
                                self.cidr = value
                            }
                            if let value = dict["Source"] as? String {
                                self.source = value
                            }
                            if let value = dict["TableId"] as? String {
                                self.tableId = value
                            }
                        }
                    }
                    public var action: String?

                    public var code: String?

                    public var conflicts: [GetWorkspaceResponseBody.Data.Provisioning.Steps.Issue.Conflicts]?

                    public var diagnosticId: String?

                    public var failedAt: String?

                    public var item: String?

                    public var requiredPrefix: Int64?

                    public override init() {
                        super.init()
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
                        if self.code != nil {
                            map["Code"] = self.code!
                        }
                        if self.conflicts != nil {
                            var tmp : [Any] = []
                            for k in self.conflicts! {
                                tmp.append(k.toMap())
                            }
                            map["Conflicts"] = tmp
                        }
                        if self.diagnosticId != nil {
                            map["DiagnosticId"] = self.diagnosticId!
                        }
                        if self.failedAt != nil {
                            map["FailedAt"] = self.failedAt!
                        }
                        if self.item != nil {
                            map["Item"] = self.item!
                        }
                        if self.requiredPrefix != nil {
                            map["RequiredPrefix"] = self.requiredPrefix!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Action"] as? String {
                            self.action = value
                        }
                        if let value = dict["Code"] as? String {
                            self.code = value
                        }
                        if let value = dict["Conflicts"] as? [Any?] {
                            var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Steps.Issue.Conflicts] = []
                            for v in value {
                                if v != nil {
                                    var model = GetWorkspaceResponseBody.Data.Provisioning.Steps.Issue.Conflicts()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.conflicts = tmp
                        }
                        if let value = dict["DiagnosticId"] as? String {
                            self.diagnosticId = value
                        }
                        if let value = dict["FailedAt"] as? String {
                            self.failedAt = value
                        }
                        if let value = dict["Item"] as? String {
                            self.item = value
                        }
                        if let value = dict["RequiredPrefix"] as? Int64 {
                            self.requiredPrefix = value
                        }
                    }
                }
                public class Items : Tea.TeaModel {
                    public class Issue : Tea.TeaModel {
                        public class Conflicts : Tea.TeaModel {
                            public var cidr: String?

                            public var source: String?

                            public var tableId: String?

                            public override init() {
                                super.init()
                            }

                            public init(_ dict: [String: Any]) {
                                super.init()
                                self.fromMap(dict)
                            }

                            public override func validate() throws -> Void {
                            }

                            public override func toMap() -> [String : Any] {
                                var map = super.toMap()
                                if self.cidr != nil {
                                    map["Cidr"] = self.cidr!
                                }
                                if self.source != nil {
                                    map["Source"] = self.source!
                                }
                                if self.tableId != nil {
                                    map["TableId"] = self.tableId!
                                }
                                return map
                            }

                            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                                guard let dict else { return }
                                if let value = dict["Cidr"] as? String {
                                    self.cidr = value
                                }
                                if let value = dict["Source"] as? String {
                                    self.source = value
                                }
                                if let value = dict["TableId"] as? String {
                                    self.tableId = value
                                }
                            }
                        }
                        public var action: String?

                        public var code: String?

                        public var conflicts: [GetWorkspaceResponseBody.Data.Provisioning.Steps.Items.Issue.Conflicts]?

                        public var diagnosticId: String?

                        public var failedAt: String?

                        public var item: String?

                        public var requiredPrefix: Int64?

                        public override init() {
                            super.init()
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
                            if self.code != nil {
                                map["Code"] = self.code!
                            }
                            if self.conflicts != nil {
                                var tmp : [Any] = []
                                for k in self.conflicts! {
                                    tmp.append(k.toMap())
                                }
                                map["Conflicts"] = tmp
                            }
                            if self.diagnosticId != nil {
                                map["DiagnosticId"] = self.diagnosticId!
                            }
                            if self.failedAt != nil {
                                map["FailedAt"] = self.failedAt!
                            }
                            if self.item != nil {
                                map["Item"] = self.item!
                            }
                            if self.requiredPrefix != nil {
                                map["RequiredPrefix"] = self.requiredPrefix!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["Action"] as? String {
                                self.action = value
                            }
                            if let value = dict["Code"] as? String {
                                self.code = value
                            }
                            if let value = dict["Conflicts"] as? [Any?] {
                                var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Steps.Items.Issue.Conflicts] = []
                                for v in value {
                                    if v != nil {
                                        var model = GetWorkspaceResponseBody.Data.Provisioning.Steps.Items.Issue.Conflicts()
                                        if v != nil {
                                            model.fromMap(v as? [String: Any?])
                                        }
                                        tmp.append(model)
                                    }
                                }
                                self.conflicts = tmp
                            }
                            if let value = dict["DiagnosticId"] as? String {
                                self.diagnosticId = value
                            }
                            if let value = dict["FailedAt"] as? String {
                                self.failedAt = value
                            }
                            if let value = dict["Item"] as? String {
                                self.item = value
                            }
                            if let value = dict["RequiredPrefix"] as? Int64 {
                                self.requiredPrefix = value
                            }
                        }
                    }
                    public var issue: GetWorkspaceResponseBody.Data.Provisioning.Steps.Items.Issue?

                    public var name: String?

                    public var state: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.issue?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.issue != nil {
                            map["Issue"] = self.issue?.toMap()
                        }
                        if self.name != nil {
                            map["Name"] = self.name!
                        }
                        if self.state != nil {
                            map["State"] = self.state!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Issue"] as? [String: Any?] {
                            var model = GetWorkspaceResponseBody.Data.Provisioning.Steps.Items.Issue()
                            model.fromMap(value)
                            self.issue = model
                        }
                        if let value = dict["Name"] as? String {
                            self.name = value
                        }
                        if let value = dict["State"] as? String {
                            self.state = value
                        }
                    }
                }
                public var blockedBy: String?

                public var detail: String?

                public var issue: GetWorkspaceResponseBody.Data.Provisioning.Steps.Issue?

                public var items: [GetWorkspaceResponseBody.Data.Provisioning.Steps.Items]?

                public var kind: String?

                public var state: String?

                public var verifying: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.issue?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.blockedBy != nil {
                        map["BlockedBy"] = self.blockedBy!
                    }
                    if self.detail != nil {
                        map["Detail"] = self.detail!
                    }
                    if self.issue != nil {
                        map["Issue"] = self.issue?.toMap()
                    }
                    if self.items != nil {
                        var tmp : [Any] = []
                        for k in self.items! {
                            tmp.append(k.toMap())
                        }
                        map["Items"] = tmp
                    }
                    if self.kind != nil {
                        map["Kind"] = self.kind!
                    }
                    if self.state != nil {
                        map["State"] = self.state!
                    }
                    if self.verifying != nil {
                        map["Verifying"] = self.verifying!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["BlockedBy"] as? String {
                        self.blockedBy = value
                    }
                    if let value = dict["Detail"] as? String {
                        self.detail = value
                    }
                    if let value = dict["Issue"] as? [String: Any?] {
                        var model = GetWorkspaceResponseBody.Data.Provisioning.Steps.Issue()
                        model.fromMap(value)
                        self.issue = model
                    }
                    if let value = dict["Items"] as? [Any?] {
                        var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Steps.Items] = []
                        for v in value {
                            if v != nil {
                                var model = GetWorkspaceResponseBody.Data.Provisioning.Steps.Items()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.items = tmp
                    }
                    if let value = dict["Kind"] as? String {
                        self.kind = value
                    }
                    if let value = dict["State"] as? String {
                        self.state = value
                    }
                    if let value = dict["Verifying"] as? Bool {
                        self.verifying = value
                    }
                }
            }
            public var active: Bool?

            public var archived: Bool?

            public var peering: GetWorkspaceResponseBody.Data.Provisioning.Peering?

            public var runtime: GetWorkspaceResponseBody.Data.Provisioning.Runtime?

            public var steps: [GetWorkspaceResponseBody.Data.Provisioning.Steps]?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.peering?.validate()
                try self.runtime?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.active != nil {
                    map["Active"] = self.active!
                }
                if self.archived != nil {
                    map["Archived"] = self.archived!
                }
                if self.peering != nil {
                    map["Peering"] = self.peering?.toMap()
                }
                if self.runtime != nil {
                    map["Runtime"] = self.runtime?.toMap()
                }
                if self.steps != nil {
                    var tmp : [Any] = []
                    for k in self.steps! {
                        tmp.append(k.toMap())
                    }
                    map["Steps"] = tmp
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Active"] as? Bool {
                    self.active = value
                }
                if let value = dict["Archived"] as? Bool {
                    self.archived = value
                }
                if let value = dict["Peering"] as? [String: Any?] {
                    var model = GetWorkspaceResponseBody.Data.Provisioning.Peering()
                    model.fromMap(value)
                    self.peering = model
                }
                if let value = dict["Runtime"] as? [String: Any?] {
                    var model = GetWorkspaceResponseBody.Data.Provisioning.Runtime()
                    model.fromMap(value)
                    self.runtime = model
                }
                if let value = dict["Steps"] as? [Any?] {
                    var tmp : [GetWorkspaceResponseBody.Data.Provisioning.Steps] = []
                    for v in value {
                        if v != nil {
                            var model = GetWorkspaceResponseBody.Data.Provisioning.Steps()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.steps = tmp
                }
            }
        }
        public class TestNetwork : Tea.TeaModel {
            public class AffectedTasks : Tea.TeaModel {
                public var name: String?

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
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    if self.taskId != nil {
                        map["TaskId"] = self.taskId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                    if let value = dict["TaskId"] as? String {
                        self.taskId = value
                    }
                }
            }
            public class ProbeTargets : Tea.TeaModel {
                public class LatestAttempt : Tea.TeaModel {
                    public var code: String?

                    public var finishedAt: String?

                    public var historical: Bool?

                    public var operationId: String?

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
                        if self.code != nil {
                            map["Code"] = self.code!
                        }
                        if self.finishedAt != nil {
                            map["FinishedAt"] = self.finishedAt!
                        }
                        if self.historical != nil {
                            map["Historical"] = self.historical!
                        }
                        if self.operationId != nil {
                            map["OperationId"] = self.operationId!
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
                        if let value = dict["Code"] as? String {
                            self.code = value
                        }
                        if let value = dict["FinishedAt"] as? String {
                            self.finishedAt = value
                        }
                        if let value = dict["Historical"] as? Bool {
                            self.historical = value
                        }
                        if let value = dict["OperationId"] as? String {
                            self.operationId = value
                        }
                        if let value = dict["StartedAt"] as? String {
                            self.startedAt = value
                        }
                        if let value = dict["Status"] as? String {
                            self.status = value
                        }
                    }
                }
                public var address: String?

                public var latestAttempt: GetWorkspaceResponseBody.Data.TestNetwork.ProbeTargets.LatestAttempt?

                public var port: Int64?

                public var targetId: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.latestAttempt?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.address != nil {
                        map["Address"] = self.address!
                    }
                    if self.latestAttempt != nil {
                        map["LatestAttempt"] = self.latestAttempt?.toMap()
                    }
                    if self.port != nil {
                        map["Port"] = self.port!
                    }
                    if self.targetId != nil {
                        map["TargetId"] = self.targetId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Address"] as? String {
                        self.address = value
                    }
                    if let value = dict["LatestAttempt"] as? [String: Any?] {
                        var model = GetWorkspaceResponseBody.Data.TestNetwork.ProbeTargets.LatestAttempt()
                        model.fromMap(value)
                        self.latestAttempt = model
                    }
                    if let value = dict["Port"] as? Int64 {
                        self.port = value
                    }
                    if let value = dict["TargetId"] as? String {
                        self.targetId = value
                    }
                }
            }
            public class Switches : Tea.TeaModel {
                public var cidr: String?

                public var id: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.cidr != nil {
                        map["Cidr"] = self.cidr!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Cidr"] as? String {
                        self.cidr = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                }
            }
            public var affectedTasks: [GetWorkspaceResponseBody.Data.TestNetwork.AffectedTasks]?

            public var mode: String?

            public var probeTargets: [GetWorkspaceResponseBody.Data.TestNetwork.ProbeTargets]?

            public var readySwitchIds: [String]?

            public var revision: Int64?

            public var routeError: String?

            public var routeRevision: Int64?

            public var routeState: String?

            public var securityGroupIds: [String]?

            public var switches: [GetWorkspaceResponseBody.Data.TestNetwork.Switches]?

            public var verifiedRouteRevision: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.affectedTasks != nil {
                    var tmp : [Any] = []
                    for k in self.affectedTasks! {
                        tmp.append(k.toMap())
                    }
                    map["AffectedTasks"] = tmp
                }
                if self.mode != nil {
                    map["Mode"] = self.mode!
                }
                if self.probeTargets != nil {
                    var tmp : [Any] = []
                    for k in self.probeTargets! {
                        tmp.append(k.toMap())
                    }
                    map["ProbeTargets"] = tmp
                }
                if self.readySwitchIds != nil {
                    map["ReadySwitchIds"] = self.readySwitchIds!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.routeError != nil {
                    map["RouteError"] = self.routeError!
                }
                if self.routeRevision != nil {
                    map["RouteRevision"] = self.routeRevision!
                }
                if self.routeState != nil {
                    map["RouteState"] = self.routeState!
                }
                if self.securityGroupIds != nil {
                    map["SecurityGroupIds"] = self.securityGroupIds!
                }
                if self.switches != nil {
                    var tmp : [Any] = []
                    for k in self.switches! {
                        tmp.append(k.toMap())
                    }
                    map["Switches"] = tmp
                }
                if self.verifiedRouteRevision != nil {
                    map["VerifiedRouteRevision"] = self.verifiedRouteRevision!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AffectedTasks"] as? [Any?] {
                    var tmp : [GetWorkspaceResponseBody.Data.TestNetwork.AffectedTasks] = []
                    for v in value {
                        if v != nil {
                            var model = GetWorkspaceResponseBody.Data.TestNetwork.AffectedTasks()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.affectedTasks = tmp
                }
                if let value = dict["Mode"] as? String {
                    self.mode = value
                }
                if let value = dict["ProbeTargets"] as? [Any?] {
                    var tmp : [GetWorkspaceResponseBody.Data.TestNetwork.ProbeTargets] = []
                    for v in value {
                        if v != nil {
                            var model = GetWorkspaceResponseBody.Data.TestNetwork.ProbeTargets()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.probeTargets = tmp
                }
                if let value = dict["ReadySwitchIds"] as? [String] {
                    self.readySwitchIds = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["RouteError"] as? String {
                    self.routeError = value
                }
                if let value = dict["RouteRevision"] as? Int64 {
                    self.routeRevision = value
                }
                if let value = dict["RouteState"] as? String {
                    self.routeState = value
                }
                if let value = dict["SecurityGroupIds"] as? [String] {
                    self.securityGroupIds = value
                }
                if let value = dict["Switches"] as? [Any?] {
                    var tmp : [GetWorkspaceResponseBody.Data.TestNetwork.Switches] = []
                    for v in value {
                        if v != nil {
                            var model = GetWorkspaceResponseBody.Data.TestNetwork.Switches()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.switches = tmp
                }
                if let value = dict["VerifiedRouteRevision"] as? Int64 {
                    self.verifiedRouteRevision = value
                }
            }
        }
        public var capabilities: GetWorkspaceResponseBody.Data.Capabilities?

        public var customerVpcId: String?

        public var customerVpcRegion: String?

        public var description_: String?

        public var limits: GetWorkspaceResponseBody.Data.Limits?

        public var name: String?

        public var privateNetworkSetup: GetWorkspaceResponseBody.Data.PrivateNetworkSetup?

        public var provisioning: GetWorkspaceResponseBody.Data.Provisioning?

        public var regionId: String?

        public var revision: String?

        public var runtimeStatus: String?

        public var testNetwork: GetWorkspaceResponseBody.Data.TestNetwork?

        public var workspaceId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.capabilities?.validate()
            try self.limits?.validate()
            try self.privateNetworkSetup?.validate()
            try self.provisioning?.validate()
            try self.testNetwork?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.capabilities != nil {
                map["Capabilities"] = self.capabilities?.toMap()
            }
            if self.customerVpcId != nil {
                map["CustomerVpcId"] = self.customerVpcId!
            }
            if self.customerVpcRegion != nil {
                map["CustomerVpcRegion"] = self.customerVpcRegion!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.limits != nil {
                map["Limits"] = self.limits?.toMap()
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.privateNetworkSetup != nil {
                map["PrivateNetworkSetup"] = self.privateNetworkSetup?.toMap()
            }
            if self.provisioning != nil {
                map["Provisioning"] = self.provisioning?.toMap()
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.runtimeStatus != nil {
                map["RuntimeStatus"] = self.runtimeStatus!
            }
            if self.testNetwork != nil {
                map["TestNetwork"] = self.testNetwork?.toMap()
            }
            if self.workspaceId != nil {
                map["WorkspaceId"] = self.workspaceId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Capabilities"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Data.Capabilities()
                model.fromMap(value)
                self.capabilities = model
            }
            if let value = dict["CustomerVpcId"] as? String {
                self.customerVpcId = value
            }
            if let value = dict["CustomerVpcRegion"] as? String {
                self.customerVpcRegion = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["Limits"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Data.Limits()
                model.fromMap(value)
                self.limits = model
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["PrivateNetworkSetup"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Data.PrivateNetworkSetup()
                model.fromMap(value)
                self.privateNetworkSetup = model
            }
            if let value = dict["Provisioning"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Data.Provisioning()
                model.fromMap(value)
                self.provisioning = model
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["Revision"] as? String {
                self.revision = value
            }
            if let value = dict["RuntimeStatus"] as? String {
                self.runtimeStatus = value
            }
            if let value = dict["TestNetwork"] as? [String: Any?] {
                var model = GetWorkspaceResponseBody.Data.TestNetwork()
                model.fromMap(value)
                self.testNetwork = model
            }
            if let value = dict["WorkspaceId"] as? String {
                self.workspaceId = value
            }
        }
    }
    public var data: GetWorkspaceResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetWorkspaceResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetWorkspaceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetWorkspaceResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetWorkspaceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListFeatureDesignCasesRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var featureId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var testObjectRef: ListFeatureDesignCasesRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.featureId != nil {
            map["FeatureId"] = self.featureId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FeatureId"] as? String {
            self.featureId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = ListFeatureDesignCasesRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListFeatureDesignCasesShrinkRequest : Tea.TeaModel {
    public var featureId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var testObjectRefShrink: String?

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
        if self.featureId != nil {
            map["FeatureId"] = self.featureId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FeatureId"] as? String {
            self.featureId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListFeatureDesignCasesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class CaseRef : Tea.TeaModel {
                public var caseId: Int64?

                public var caseVersion: Int64?

                public var contentDigest: String?

                public var gitCommit: String?

                public var gitPath: String?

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
                    if self.caseId != nil {
                        map["CaseId"] = self.caseId!
                    }
                    if self.caseVersion != nil {
                        map["CaseVersion"] = self.caseVersion!
                    }
                    if self.contentDigest != nil {
                        map["ContentDigest"] = self.contentDigest!
                    }
                    if self.gitCommit != nil {
                        map["GitCommit"] = self.gitCommit!
                    }
                    if self.gitPath != nil {
                        map["GitPath"] = self.gitPath!
                    }
                    if self.workspaceId != nil {
                        map["WorkspaceId"] = self.workspaceId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CaseId"] as? Int64 {
                        self.caseId = value
                    }
                    if let value = dict["CaseVersion"] as? Int64 {
                        self.caseVersion = value
                    }
                    if let value = dict["ContentDigest"] as? String {
                        self.contentDigest = value
                    }
                    if let value = dict["GitCommit"] as? String {
                        self.gitCommit = value
                    }
                    if let value = dict["GitPath"] as? String {
                        self.gitPath = value
                    }
                    if let value = dict["WorkspaceId"] as? String {
                        self.workspaceId = value
                    }
                }
            }
            public var caseRef: ListFeatureDesignCasesResponseBody.Data.Items.CaseRef?

            public var enabled: Bool?

            public var featureId: String?

            public var name: String?

            public var priority: String?

            public var relationSource: String?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.caseRef?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.caseRef != nil {
                    map["CaseRef"] = self.caseRef?.toMap()
                }
                if self.enabled != nil {
                    map["Enabled"] = self.enabled!
                }
                if self.featureId != nil {
                    map["FeatureId"] = self.featureId!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.priority != nil {
                    map["Priority"] = self.priority!
                }
                if self.relationSource != nil {
                    map["RelationSource"] = self.relationSource!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CaseRef"] as? [String: Any?] {
                    var model = ListFeatureDesignCasesResponseBody.Data.Items.CaseRef()
                    model.fromMap(value)
                    self.caseRef = model
                }
                if let value = dict["Enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["FeatureId"] as? String {
                    self.featureId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Priority"] as? String {
                    self.priority = value
                }
                if let value = dict["RelationSource"] as? String {
                    self.relationSource = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListFeatureDesignCasesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListFeatureDesignCasesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListFeatureDesignCasesResponseBody.Data.Items()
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
        }
    }
    public var data: ListFeatureDesignCasesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListFeatureDesignCasesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListFeatureDesignCasesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListFeatureDesignCasesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListFeatureDesignCasesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListFeatureTestingReferencesRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var featureId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var referenceType: String?

    public var testObjectRef: ListFeatureTestingReferencesRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.featureId != nil {
            map["FeatureId"] = self.featureId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.referenceType != nil {
            map["ReferenceType"] = self.referenceType!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FeatureId"] as? String {
            self.featureId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ReferenceType"] as? String {
            self.referenceType = value
        }
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = ListFeatureTestingReferencesRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListFeatureTestingReferencesShrinkRequest : Tea.TeaModel {
    public var featureId: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var referenceType: String?

    public var testObjectRefShrink: String?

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
        if self.featureId != nil {
            map["FeatureId"] = self.featureId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.referenceType != nil {
            map["ReferenceType"] = self.referenceType!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FeatureId"] as? String {
            self.featureId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ReferenceType"] as? String {
            self.referenceType = value
        }
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListFeatureTestingReferencesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public var conversationId: String?

            public var executionId: String?

            public var featureId: String?

            public var featureRevision: Int64?

            public var referenceType: String?

            public var reportId: String?

            public var reportRevision: Int64?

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
                if self.conversationId != nil {
                    map["ConversationId"] = self.conversationId!
                }
                if self.executionId != nil {
                    map["ExecutionId"] = self.executionId!
                }
                if self.featureId != nil {
                    map["FeatureId"] = self.featureId!
                }
                if self.featureRevision != nil {
                    map["FeatureRevision"] = self.featureRevision!
                }
                if self.referenceType != nil {
                    map["ReferenceType"] = self.referenceType!
                }
                if self.reportId != nil {
                    map["ReportId"] = self.reportId!
                }
                if self.reportRevision != nil {
                    map["ReportRevision"] = self.reportRevision!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ConversationId"] as? String {
                    self.conversationId = value
                }
                if let value = dict["ExecutionId"] as? String {
                    self.executionId = value
                }
                if let value = dict["FeatureId"] as? String {
                    self.featureId = value
                }
                if let value = dict["FeatureRevision"] as? Int64 {
                    self.featureRevision = value
                }
                if let value = dict["ReferenceType"] as? String {
                    self.referenceType = value
                }
                if let value = dict["ReportId"] as? String {
                    self.reportId = value
                }
                if let value = dict["ReportRevision"] as? Int64 {
                    self.reportRevision = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListFeatureTestingReferencesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListFeatureTestingReferencesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListFeatureTestingReferencesResponseBody.Data.Items()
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
        }
    }
    public var data: ListFeatureTestingReferencesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListFeatureTestingReferencesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListFeatureTestingReferencesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListFeatureTestingReferencesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListFeatureTestingReferencesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListKnowledgeBasesRequest : Tea.TeaModel {
    public var keyword: String?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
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
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListKnowledgeBasesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public var description_: String?

            public var fileCount: Int64?

            public var knowledgeBaseId: String?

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
                    map["Description"] = self.description_!
                }
                if self.fileCount != nil {
                    map["FileCount"] = self.fileCount!
                }
                if self.knowledgeBaseId != nil {
                    map["KnowledgeBaseId"] = self.knowledgeBaseId!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["FileCount"] as? Int64 {
                    self.fileCount = value
                }
                if let value = dict["KnowledgeBaseId"] as? String {
                    self.knowledgeBaseId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListKnowledgeBasesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListKnowledgeBasesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListKnowledgeBasesResponseBody.Data.Items()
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
        }
    }
    public var data: ListKnowledgeBasesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListKnowledgeBasesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListKnowledgeBasesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListKnowledgeBasesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListKnowledgeBasesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListKnowledgeFilesRequest : Tea.TeaModel {
    public var directoryPath: String?

    public var keyword: String?

    public var knowledgeBaseId: String?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.directoryPath != nil {
            map["DirectoryPath"] = self.directoryPath!
        }
        if self.keyword != nil {
            map["Keyword"] = self.keyword!
        }
        if self.knowledgeBaseId != nil {
            map["KnowledgeBaseId"] = self.knowledgeBaseId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DirectoryPath"] as? String {
            self.directoryPath = value
        }
        if let value = dict["Keyword"] as? String {
            self.keyword = value
        }
        if let value = dict["KnowledgeBaseId"] as? String {
            self.knowledgeBaseId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListKnowledgeFilesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public var digest: String?

            public var fileId: String?

            public var knowledgeBaseId: String?

            public var name: String?

            public var parseStatus: String?

            public var relativePath: String?

            public var sizeBytes: Int64?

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
                if self.digest != nil {
                    map["Digest"] = self.digest!
                }
                if self.fileId != nil {
                    map["FileId"] = self.fileId!
                }
                if self.knowledgeBaseId != nil {
                    map["KnowledgeBaseId"] = self.knowledgeBaseId!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.parseStatus != nil {
                    map["ParseStatus"] = self.parseStatus!
                }
                if self.relativePath != nil {
                    map["RelativePath"] = self.relativePath!
                }
                if self.sizeBytes != nil {
                    map["SizeBytes"] = self.sizeBytes!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Digest"] as? String {
                    self.digest = value
                }
                if let value = dict["FileId"] as? String {
                    self.fileId = value
                }
                if let value = dict["KnowledgeBaseId"] as? String {
                    self.knowledgeBaseId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["ParseStatus"] as? String {
                    self.parseStatus = value
                }
                if let value = dict["RelativePath"] as? String {
                    self.relativePath = value
                }
                if let value = dict["SizeBytes"] as? Int64 {
                    self.sizeBytes = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListKnowledgeFilesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListKnowledgeFilesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListKnowledgeFilesResponseBody.Data.Items()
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
        }
    }
    public var data: ListKnowledgeFilesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListKnowledgeFilesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListKnowledgeFilesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListKnowledgeFilesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListKnowledgeFilesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSessionMessagesRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var sessionId: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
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
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListSessionMessagesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class RuntimeInput : Tea.TeaModel {
                public var inputId: String?

                public var ordinal: Int64?

                public var reply: String?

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
                    if self.inputId != nil {
                        map["InputId"] = self.inputId!
                    }
                    if self.ordinal != nil {
                        map["Ordinal"] = self.ordinal!
                    }
                    if self.reply != nil {
                        map["Reply"] = self.reply!
                    }
                    if self.status != nil {
                        map["Status"] = self.status!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["InputId"] as? String {
                        self.inputId = value
                    }
                    if let value = dict["Ordinal"] as? Int64 {
                        self.ordinal = value
                    }
                    if let value = dict["Reply"] as? String {
                        self.reply = value
                    }
                    if let value = dict["Status"] as? String {
                        self.status = value
                    }
                }
            }
            public var createdAt: String?

            public var messageId: String?

            public var role: String?

            public var runId: String?

            public var runtimeInput: ListSessionMessagesResponseBody.Data.Items.RuntimeInput?

            public var text: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.runtimeInput?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.createdAt != nil {
                    map["CreatedAt"] = self.createdAt!
                }
                if self.messageId != nil {
                    map["MessageId"] = self.messageId!
                }
                if self.role != nil {
                    map["Role"] = self.role!
                }
                if self.runId != nil {
                    map["RunId"] = self.runId!
                }
                if self.runtimeInput != nil {
                    map["RuntimeInput"] = self.runtimeInput?.toMap()
                }
                if self.text != nil {
                    map["Text"] = self.text!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CreatedAt"] as? String {
                    self.createdAt = value
                }
                if let value = dict["MessageId"] as? String {
                    self.messageId = value
                }
                if let value = dict["Role"] as? String {
                    self.role = value
                }
                if let value = dict["RunId"] as? String {
                    self.runId = value
                }
                if let value = dict["RuntimeInput"] as? [String: Any?] {
                    var model = ListSessionMessagesResponseBody.Data.Items.RuntimeInput()
                    model.fromMap(value)
                    self.runtimeInput = model
                }
                if let value = dict["Text"] as? String {
                    self.text = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListSessionMessagesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListSessionMessagesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListSessionMessagesResponseBody.Data.Items()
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
        }
    }
    public var data: ListSessionMessagesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListSessionMessagesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListSessionMessagesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSessionMessagesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSessionMessagesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSessionsRequest : Tea.TeaModel {
    public var archived: Bool?

    public var keyword: String?

    public var maxResults: Int32?

    public var nextToken: String?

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
        if self.archived != nil {
            map["Archived"] = self.archived!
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
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Archived"] as? Bool {
            self.archived = value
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
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListSessionsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public var archived: Bool?

            public var archivedAt: String?

            public var createdAt: String?

            public var lifecycleETag: String?

            public var revision: Int64?

            public var sessionId: String?

            public var title: String?

            public var updatedAt: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.archived != nil {
                    map["Archived"] = self.archived!
                }
                if self.archivedAt != nil {
                    map["ArchivedAt"] = self.archivedAt!
                }
                if self.createdAt != nil {
                    map["CreatedAt"] = self.createdAt!
                }
                if self.lifecycleETag != nil {
                    map["LifecycleETag"] = self.lifecycleETag!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.sessionId != nil {
                    map["SessionId"] = self.sessionId!
                }
                if self.title != nil {
                    map["Title"] = self.title!
                }
                if self.updatedAt != nil {
                    map["UpdatedAt"] = self.updatedAt!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Archived"] as? Bool {
                    self.archived = value
                }
                if let value = dict["ArchivedAt"] as? String {
                    self.archivedAt = value
                }
                if let value = dict["CreatedAt"] as? String {
                    self.createdAt = value
                }
                if let value = dict["LifecycleETag"] as? String {
                    self.lifecycleETag = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["SessionId"] as? String {
                    self.sessionId = value
                }
                if let value = dict["Title"] as? String {
                    self.title = value
                }
                if let value = dict["UpdatedAt"] as? String {
                    self.updatedAt = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListSessionsResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListSessionsResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListSessionsResponseBody.Data.Items()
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
        }
    }
    public var data: ListSessionsResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListSessionsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListSessionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSessionsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListSessionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTestObjectCaseSetsRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var maxResults: Int32?

    public var nextToken: String?

    public var testObjectRef: ListTestObjectCaseSetsRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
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
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = ListTestObjectCaseSetsRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectCaseSetsShrinkRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var nextToken: String?

    public var testObjectRefShrink: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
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
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectCaseSetsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public var caseCount: Int64?

            public var caseSetId: Int64?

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
                if self.caseCount != nil {
                    map["CaseCount"] = self.caseCount!
                }
                if self.caseSetId != nil {
                    map["CaseSetId"] = self.caseSetId!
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
                if let value = dict["CaseCount"] as? Int64 {
                    self.caseCount = value
                }
                if let value = dict["CaseSetId"] as? Int64 {
                    self.caseSetId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListTestObjectCaseSetsResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListTestObjectCaseSetsResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListTestObjectCaseSetsResponseBody.Data.Items()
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
        }
    }
    public var data: ListTestObjectCaseSetsResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListTestObjectCaseSetsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListTestObjectCaseSetsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTestObjectCaseSetsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTestObjectCaseSetsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTestObjectCasesRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var caseSetId: Int64?

    public var maxResults: Int32?

    public var nextToken: String?

    public var testObjectRef: ListTestObjectCasesRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.caseSetId != nil {
            map["CaseSetId"] = self.caseSetId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CaseSetId"] as? Int64 {
            self.caseSetId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = ListTestObjectCasesRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectCasesShrinkRequest : Tea.TeaModel {
    public var caseSetId: Int64?

    public var maxResults: Int32?

    public var nextToken: String?

    public var testObjectRefShrink: String?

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
        if self.caseSetId != nil {
            map["CaseSetId"] = self.caseSetId!
        }
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CaseSetId"] as? Int64 {
            self.caseSetId = value
        }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectCasesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class CaseRef : Tea.TeaModel {
                public var caseId: Int64?

                public var caseVersion: Int64?

                public var contentDigest: String?

                public var gitCommit: String?

                public var gitPath: String?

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
                    if self.caseId != nil {
                        map["CaseId"] = self.caseId!
                    }
                    if self.caseVersion != nil {
                        map["CaseVersion"] = self.caseVersion!
                    }
                    if self.contentDigest != nil {
                        map["ContentDigest"] = self.contentDigest!
                    }
                    if self.gitCommit != nil {
                        map["GitCommit"] = self.gitCommit!
                    }
                    if self.gitPath != nil {
                        map["GitPath"] = self.gitPath!
                    }
                    if self.workspaceId != nil {
                        map["WorkspaceId"] = self.workspaceId!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["CaseId"] as? Int64 {
                        self.caseId = value
                    }
                    if let value = dict["CaseVersion"] as? Int64 {
                        self.caseVersion = value
                    }
                    if let value = dict["ContentDigest"] as? String {
                        self.contentDigest = value
                    }
                    if let value = dict["GitCommit"] as? String {
                        self.gitCommit = value
                    }
                    if let value = dict["GitPath"] as? String {
                        self.gitPath = value
                    }
                    if let value = dict["WorkspaceId"] as? String {
                        self.workspaceId = value
                    }
                }
            }
            public var caseRef: ListTestObjectCasesResponseBody.Data.Items.CaseRef?

            public var enabled: Bool?

            public var name: String?

            public var priority: String?

            public var type: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.caseRef?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.caseRef != nil {
                    map["CaseRef"] = self.caseRef?.toMap()
                }
                if self.enabled != nil {
                    map["Enabled"] = self.enabled!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.priority != nil {
                    map["Priority"] = self.priority!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CaseRef"] as? [String: Any?] {
                    var model = ListTestObjectCasesResponseBody.Data.Items.CaseRef()
                    model.fromMap(value)
                    self.caseRef = model
                }
                if let value = dict["Enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Priority"] as? String {
                    self.priority = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListTestObjectCasesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListTestObjectCasesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListTestObjectCasesResponseBody.Data.Items()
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
        }
    }
    public var data: ListTestObjectCasesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListTestObjectCasesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListTestObjectCasesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTestObjectCasesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTestObjectCasesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTestObjectFeaturesRequest : Tea.TeaModel {
    public class TestObjectRef : Tea.TeaModel {
        public var digest: String?

        public var id: String?

        public var objectType: String?

        public var refType: String?

        public var revision: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.digest != nil {
                map["Digest"] = self.digest!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.objectType != nil {
                map["ObjectType"] = self.objectType!
            }
            if self.refType != nil {
                map["RefType"] = self.refType!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Digest"] as? String {
                self.digest = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["ObjectType"] as? String {
                self.objectType = value
            }
            if let value = dict["RefType"] as? String {
                self.refType = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
        }
    }
    public var maxResults: Int32?

    public var moduleId: String?

    public var nextToken: String?

    public var targetId: String?

    public var testObjectRef: ListTestObjectFeaturesRequest.TestObjectRef?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.testObjectRef?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.moduleId != nil {
            map["ModuleId"] = self.moduleId!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.targetId != nil {
            map["TargetId"] = self.targetId!
        }
        if self.testObjectRef != nil {
            map["TestObjectRef"] = self.testObjectRef?.toMap()
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["ModuleId"] as? String {
            self.moduleId = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["TargetId"] as? String {
            self.targetId = value
        }
        if let value = dict["TestObjectRef"] as? [String: Any?] {
            var model = ListTestObjectFeaturesRequest.TestObjectRef()
            model.fromMap(value)
            self.testObjectRef = model
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectFeaturesShrinkRequest : Tea.TeaModel {
    public var maxResults: Int32?

    public var moduleId: String?

    public var nextToken: String?

    public var targetId: String?

    public var testObjectRefShrink: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.moduleId != nil {
            map["ModuleId"] = self.moduleId!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.targetId != nil {
            map["TargetId"] = self.targetId!
        }
        if self.testObjectRefShrink != nil {
            map["TestObjectRef"] = self.testObjectRefShrink!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["ModuleId"] as? String {
            self.moduleId = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["TargetId"] as? String {
            self.targetId = value
        }
        if let value = dict["TestObjectRef"] as? String {
            self.testObjectRefShrink = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectFeaturesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class TargetScope : Tea.TeaModel {
                public class Apis : Tea.TeaModel {
                    public var accessConfigKey: String?

                    public var configId: String?

                    public var documentedOnly: Bool?

                    public var method: String?

                    public var operationId: String?

                    public var path: String?

                    public var targetId: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.accessConfigKey != nil {
                            map["AccessConfigKey"] = self.accessConfigKey!
                        }
                        if self.configId != nil {
                            map["ConfigId"] = self.configId!
                        }
                        if self.documentedOnly != nil {
                            map["DocumentedOnly"] = self.documentedOnly!
                        }
                        if self.method != nil {
                            map["Method"] = self.method!
                        }
                        if self.operationId != nil {
                            map["OperationId"] = self.operationId!
                        }
                        if self.path != nil {
                            map["Path"] = self.path!
                        }
                        if self.targetId != nil {
                            map["TargetId"] = self.targetId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["AccessConfigKey"] as? String {
                            self.accessConfigKey = value
                        }
                        if let value = dict["ConfigId"] as? String {
                            self.configId = value
                        }
                        if let value = dict["DocumentedOnly"] as? Bool {
                            self.documentedOnly = value
                        }
                        if let value = dict["Method"] as? String {
                            self.method = value
                        }
                        if let value = dict["OperationId"] as? String {
                            self.operationId = value
                        }
                        if let value = dict["Path"] as? String {
                            self.path = value
                        }
                        if let value = dict["TargetId"] as? String {
                            self.targetId = value
                        }
                    }
                }
                public class Scenarios : Tea.TeaModel {
                    public class Operations : Tea.TeaModel {
                        public var accessConfigKey: String?

                        public var configId: String?

                        public var documentedOnly: Bool?

                        public var method: String?

                        public var operationId: String?

                        public var path: String?

                        public var targetId: String?

                        public override init() {
                            super.init()
                        }

                        public init(_ dict: [String: Any]) {
                            super.init()
                            self.fromMap(dict)
                        }

                        public override func validate() throws -> Void {
                        }

                        public override func toMap() -> [String : Any] {
                            var map = super.toMap()
                            if self.accessConfigKey != nil {
                                map["AccessConfigKey"] = self.accessConfigKey!
                            }
                            if self.configId != nil {
                                map["ConfigId"] = self.configId!
                            }
                            if self.documentedOnly != nil {
                                map["DocumentedOnly"] = self.documentedOnly!
                            }
                            if self.method != nil {
                                map["Method"] = self.method!
                            }
                            if self.operationId != nil {
                                map["OperationId"] = self.operationId!
                            }
                            if self.path != nil {
                                map["Path"] = self.path!
                            }
                            if self.targetId != nil {
                                map["TargetId"] = self.targetId!
                            }
                            return map
                        }

                        public override func fromMap(_ dict: [String: Any?]?) -> Void {
                            guard let dict else { return }
                            if let value = dict["AccessConfigKey"] as? String {
                                self.accessConfigKey = value
                            }
                            if let value = dict["ConfigId"] as? String {
                                self.configId = value
                            }
                            if let value = dict["DocumentedOnly"] as? Bool {
                                self.documentedOnly = value
                            }
                            if let value = dict["Method"] as? String {
                                self.method = value
                            }
                            if let value = dict["OperationId"] as? String {
                                self.operationId = value
                            }
                            if let value = dict["Path"] as? String {
                                self.path = value
                            }
                            if let value = dict["TargetId"] as? String {
                                self.targetId = value
                            }
                        }
                    }
                    public var constraints: [String]?

                    public var expected: String?

                    public var id: String?

                    public var name: String?

                    public var operations: [ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Scenarios.Operations]?

                    public var requiredAssertions: [String]?

                    public override init() {
                        super.init()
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
                        if self.expected != nil {
                            map["Expected"] = self.expected!
                        }
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.name != nil {
                            map["Name"] = self.name!
                        }
                        if self.operations != nil {
                            var tmp : [Any] = []
                            for k in self.operations! {
                                tmp.append(k.toMap())
                            }
                            map["Operations"] = tmp
                        }
                        if self.requiredAssertions != nil {
                            map["RequiredAssertions"] = self.requiredAssertions!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Constraints"] as? [String] {
                            self.constraints = value
                        }
                        if let value = dict["Expected"] as? String {
                            self.expected = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["Name"] as? String {
                            self.name = value
                        }
                        if let value = dict["Operations"] as? [Any?] {
                            var tmp : [ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Scenarios.Operations] = []
                            for v in value {
                                if v != nil {
                                    var model = ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Scenarios.Operations()
                                    if v != nil {
                                        model.fromMap(v as? [String: Any?])
                                    }
                                    tmp.append(model)
                                }
                            }
                            self.operations = tmp
                        }
                        if let value = dict["RequiredAssertions"] as? [String] {
                            self.requiredAssertions = value
                        }
                    }
                }
                public var apis: [ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Apis]?

                public var configIds: [String]?

                public var scenarios: [ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Scenarios]?

                public var targetIds: [String]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.apis != nil {
                        var tmp : [Any] = []
                        for k in self.apis! {
                            tmp.append(k.toMap())
                        }
                        map["Apis"] = tmp
                    }
                    if self.configIds != nil {
                        map["ConfigIds"] = self.configIds!
                    }
                    if self.scenarios != nil {
                        var tmp : [Any] = []
                        for k in self.scenarios! {
                            tmp.append(k.toMap())
                        }
                        map["Scenarios"] = tmp
                    }
                    if self.targetIds != nil {
                        map["TargetIds"] = self.targetIds!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Apis"] as? [Any?] {
                        var tmp : [ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Apis] = []
                        for v in value {
                            if v != nil {
                                var model = ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Apis()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.apis = tmp
                    }
                    if let value = dict["ConfigIds"] as? [String] {
                        self.configIds = value
                    }
                    if let value = dict["Scenarios"] as? [Any?] {
                        var tmp : [ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Scenarios] = []
                        for v in value {
                            if v != nil {
                                var model = ListTestObjectFeaturesResponseBody.Data.Items.TargetScope.Scenarios()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.scenarios = tmp
                    }
                    if let value = dict["TargetIds"] as? [String] {
                        self.targetIds = value
                    }
                }
            }
            public var description_: String?

            public var id: String?

            public var moduleId: String?

            public var name: String?

            public var position: Int64?

            public var revision: Int64?

            public var targetScope: ListTestObjectFeaturesResponseBody.Data.Items.TargetScope?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.targetScope?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.moduleId != nil {
                    map["ModuleId"] = self.moduleId!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.position != nil {
                    map["Position"] = self.position!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.targetScope != nil {
                    map["TargetScope"] = self.targetScope?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["ModuleId"] as? String {
                    self.moduleId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Position"] as? Int64 {
                    self.position = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["TargetScope"] as? [String: Any?] {
                    var model = ListTestObjectFeaturesResponseBody.Data.Items.TargetScope()
                    model.fromMap(value)
                    self.targetScope = model
                }
            }
        }
        public class Modules : Tea.TeaModel {
            public var id: String?

            public var name: String?

            public var parentModuleId: String?

            public var position: Int64?

            public override init() {
                super.init()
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
                if self.parentModuleId != nil {
                    map["ParentModuleId"] = self.parentModuleId!
                }
                if self.position != nil {
                    map["Position"] = self.position!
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
                if let value = dict["ParentModuleId"] as? String {
                    self.parentModuleId = value
                }
                if let value = dict["Position"] as? Int64 {
                    self.position = value
                }
            }
        }
        public var catalogRevision: Int64?

        public var featureMapStatus: String?

        public var hasMore: Bool?

        public var items: [ListTestObjectFeaturesResponseBody.Data.Items]?

        public var maxResults: Int32?

        public var modules: [ListTestObjectFeaturesResponseBody.Data.Modules]?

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
            if self.catalogRevision != nil {
                map["CatalogRevision"] = self.catalogRevision!
            }
            if self.featureMapStatus != nil {
                map["FeatureMapStatus"] = self.featureMapStatus!
            }
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            if self.modules != nil {
                var tmp : [Any] = []
                for k in self.modules! {
                    tmp.append(k.toMap())
                }
                map["Modules"] = tmp
            }
            if self.nextToken != nil {
                map["NextToken"] = self.nextToken!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CatalogRevision"] as? Int64 {
                self.catalogRevision = value
            }
            if let value = dict["FeatureMapStatus"] as? String {
                self.featureMapStatus = value
            }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListTestObjectFeaturesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListTestObjectFeaturesResponseBody.Data.Items()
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
            if let value = dict["Modules"] as? [Any?] {
                var tmp : [ListTestObjectFeaturesResponseBody.Data.Modules] = []
                for v in value {
                    if v != nil {
                        var model = ListTestObjectFeaturesResponseBody.Data.Modules()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.modules = tmp
            }
            if let value = dict["NextToken"] as? String {
                self.nextToken = value
            }
        }
    }
    public var data: ListTestObjectFeaturesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListTestObjectFeaturesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListTestObjectFeaturesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTestObjectFeaturesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTestObjectFeaturesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTestObjectsRequest : Tea.TeaModel {
    public var keyword: String?

    public var maxResults: Int32?

    public var nextToken: String?

    public var objectType: String?

    public var refType: String?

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
        if self.maxResults != nil {
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.objectType != nil {
            map["ObjectType"] = self.objectType!
        }
        if self.refType != nil {
            map["RefType"] = self.refType!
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
        if let value = dict["MaxResults"] as? Int32 {
            self.maxResults = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["ObjectType"] as? String {
            self.objectType = value
        }
        if let value = dict["RefType"] as? String {
            self.refType = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class ListTestObjectsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class Capabilities : Tea.TeaModel {
                public var objectType: String?

                public var supportsCaseGeneration: Bool?

                public var supportsConversationTesting: Bool?

                public var supportsStructuredTesting: Bool?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.objectType != nil {
                        map["ObjectType"] = self.objectType!
                    }
                    if self.supportsCaseGeneration != nil {
                        map["SupportsCaseGeneration"] = self.supportsCaseGeneration!
                    }
                    if self.supportsConversationTesting != nil {
                        map["SupportsConversationTesting"] = self.supportsConversationTesting!
                    }
                    if self.supportsStructuredTesting != nil {
                        map["SupportsStructuredTesting"] = self.supportsStructuredTesting!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ObjectType"] as? String {
                        self.objectType = value
                    }
                    if let value = dict["SupportsCaseGeneration"] as? Bool {
                        self.supportsCaseGeneration = value
                    }
                    if let value = dict["SupportsConversationTesting"] as? Bool {
                        self.supportsConversationTesting = value
                    }
                    if let value = dict["SupportsStructuredTesting"] as? Bool {
                        self.supportsStructuredTesting = value
                    }
                }
            }
            public class TestObjectRef : Tea.TeaModel {
                public var digest: String?

                public var id: String?

                public var objectType: String?

                public var refType: String?

                public var revision: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.digest != nil {
                        map["Digest"] = self.digest!
                    }
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.objectType != nil {
                        map["ObjectType"] = self.objectType!
                    }
                    if self.refType != nil {
                        map["RefType"] = self.refType!
                    }
                    if self.revision != nil {
                        map["Revision"] = self.revision!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Digest"] as? String {
                        self.digest = value
                    }
                    if let value = dict["Id"] as? String {
                        self.id = value
                    }
                    if let value = dict["ObjectType"] as? String {
                        self.objectType = value
                    }
                    if let value = dict["RefType"] as? String {
                        self.refType = value
                    }
                    if let value = dict["Revision"] as? Int64 {
                        self.revision = value
                    }
                }
            }
            public var capabilities: ListTestObjectsResponseBody.Data.Items.Capabilities?

            public var description_: String?

            public var digest: String?

            public var name: String?

            public var revision: String?

            public var testObjectRef: ListTestObjectsResponseBody.Data.Items.TestObjectRef?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.capabilities?.validate()
                try self.testObjectRef?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.capabilities != nil {
                    map["Capabilities"] = self.capabilities?.toMap()
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.digest != nil {
                    map["Digest"] = self.digest!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.testObjectRef != nil {
                    map["TestObjectRef"] = self.testObjectRef?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Capabilities"] as? [String: Any?] {
                    var model = ListTestObjectsResponseBody.Data.Items.Capabilities()
                    model.fromMap(value)
                    self.capabilities = model
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Digest"] as? String {
                    self.digest = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Revision"] as? String {
                    self.revision = value
                }
                if let value = dict["TestObjectRef"] as? [String: Any?] {
                    var model = ListTestObjectsResponseBody.Data.Items.TestObjectRef()
                    model.fromMap(value)
                    self.testObjectRef = model
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListTestObjectsResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListTestObjectsResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListTestObjectsResponseBody.Data.Items()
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
        }
    }
    public var data: ListTestObjectsResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListTestObjectsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListTestObjectsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTestObjectsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListTestObjectsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListWorkspacesRequest : Tea.TeaModel {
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
            map["MaxResults"] = self.maxResults!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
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
    }
}

public class ListWorkspacesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Items : Tea.TeaModel {
            public class TestNetwork : Tea.TeaModel {
                public class AffectedTasks : Tea.TeaModel {
                    public var name: String?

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
                        if self.name != nil {
                            map["Name"] = self.name!
                        }
                        if self.taskId != nil {
                            map["TaskId"] = self.taskId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Name"] as? String {
                            self.name = value
                        }
                        if let value = dict["TaskId"] as? String {
                            self.taskId = value
                        }
                    }
                }
                public class ProbeTargets : Tea.TeaModel {
                    public class LatestAttempt : Tea.TeaModel {
                        public var code: String?

                        public var finishedAt: String?

                        public var historical: Bool?

                        public var operationId: String?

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
                            if self.code != nil {
                                map["Code"] = self.code!
                            }
                            if self.finishedAt != nil {
                                map["FinishedAt"] = self.finishedAt!
                            }
                            if self.historical != nil {
                                map["Historical"] = self.historical!
                            }
                            if self.operationId != nil {
                                map["OperationId"] = self.operationId!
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
                            if let value = dict["Code"] as? String {
                                self.code = value
                            }
                            if let value = dict["FinishedAt"] as? String {
                                self.finishedAt = value
                            }
                            if let value = dict["Historical"] as? Bool {
                                self.historical = value
                            }
                            if let value = dict["OperationId"] as? String {
                                self.operationId = value
                            }
                            if let value = dict["StartedAt"] as? String {
                                self.startedAt = value
                            }
                            if let value = dict["Status"] as? String {
                                self.status = value
                            }
                        }
                    }
                    public var address: String?

                    public var latestAttempt: ListWorkspacesResponseBody.Data.Items.TestNetwork.ProbeTargets.LatestAttempt?

                    public var port: Int64?

                    public var targetId: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                        try self.latestAttempt?.validate()
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.address != nil {
                            map["Address"] = self.address!
                        }
                        if self.latestAttempt != nil {
                            map["LatestAttempt"] = self.latestAttempt?.toMap()
                        }
                        if self.port != nil {
                            map["Port"] = self.port!
                        }
                        if self.targetId != nil {
                            map["TargetId"] = self.targetId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Address"] as? String {
                            self.address = value
                        }
                        if let value = dict["LatestAttempt"] as? [String: Any?] {
                            var model = ListWorkspacesResponseBody.Data.Items.TestNetwork.ProbeTargets.LatestAttempt()
                            model.fromMap(value)
                            self.latestAttempt = model
                        }
                        if let value = dict["Port"] as? Int64 {
                            self.port = value
                        }
                        if let value = dict["TargetId"] as? String {
                            self.targetId = value
                        }
                    }
                }
                public class Switches : Tea.TeaModel {
                    public var cidr: String?

                    public var id: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.cidr != nil {
                            map["Cidr"] = self.cidr!
                        }
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Cidr"] as? String {
                            self.cidr = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                    }
                }
                public var affectedTasks: [ListWorkspacesResponseBody.Data.Items.TestNetwork.AffectedTasks]?

                public var mode: String?

                public var probeTargets: [ListWorkspacesResponseBody.Data.Items.TestNetwork.ProbeTargets]?

                public var readySwitchIds: [String]?

                public var revision: Int64?

                public var routeError: String?

                public var routeRevision: Int64?

                public var routeState: String?

                public var securityGroupIds: [String]?

                public var switches: [ListWorkspacesResponseBody.Data.Items.TestNetwork.Switches]?

                public var verifiedRouteRevision: Int64?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.affectedTasks != nil {
                        var tmp : [Any] = []
                        for k in self.affectedTasks! {
                            tmp.append(k.toMap())
                        }
                        map["AffectedTasks"] = tmp
                    }
                    if self.mode != nil {
                        map["Mode"] = self.mode!
                    }
                    if self.probeTargets != nil {
                        var tmp : [Any] = []
                        for k in self.probeTargets! {
                            tmp.append(k.toMap())
                        }
                        map["ProbeTargets"] = tmp
                    }
                    if self.readySwitchIds != nil {
                        map["ReadySwitchIds"] = self.readySwitchIds!
                    }
                    if self.revision != nil {
                        map["Revision"] = self.revision!
                    }
                    if self.routeError != nil {
                        map["RouteError"] = self.routeError!
                    }
                    if self.routeRevision != nil {
                        map["RouteRevision"] = self.routeRevision!
                    }
                    if self.routeState != nil {
                        map["RouteState"] = self.routeState!
                    }
                    if self.securityGroupIds != nil {
                        map["SecurityGroupIds"] = self.securityGroupIds!
                    }
                    if self.switches != nil {
                        var tmp : [Any] = []
                        for k in self.switches! {
                            tmp.append(k.toMap())
                        }
                        map["Switches"] = tmp
                    }
                    if self.verifiedRouteRevision != nil {
                        map["VerifiedRouteRevision"] = self.verifiedRouteRevision!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AffectedTasks"] as? [Any?] {
                        var tmp : [ListWorkspacesResponseBody.Data.Items.TestNetwork.AffectedTasks] = []
                        for v in value {
                            if v != nil {
                                var model = ListWorkspacesResponseBody.Data.Items.TestNetwork.AffectedTasks()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.affectedTasks = tmp
                    }
                    if let value = dict["Mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["ProbeTargets"] as? [Any?] {
                        var tmp : [ListWorkspacesResponseBody.Data.Items.TestNetwork.ProbeTargets] = []
                        for v in value {
                            if v != nil {
                                var model = ListWorkspacesResponseBody.Data.Items.TestNetwork.ProbeTargets()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.probeTargets = tmp
                    }
                    if let value = dict["ReadySwitchIds"] as? [String] {
                        self.readySwitchIds = value
                    }
                    if let value = dict["Revision"] as? Int64 {
                        self.revision = value
                    }
                    if let value = dict["RouteError"] as? String {
                        self.routeError = value
                    }
                    if let value = dict["RouteRevision"] as? Int64 {
                        self.routeRevision = value
                    }
                    if let value = dict["RouteState"] as? String {
                        self.routeState = value
                    }
                    if let value = dict["SecurityGroupIds"] as? [String] {
                        self.securityGroupIds = value
                    }
                    if let value = dict["Switches"] as? [Any?] {
                        var tmp : [ListWorkspacesResponseBody.Data.Items.TestNetwork.Switches] = []
                        for v in value {
                            if v != nil {
                                var model = ListWorkspacesResponseBody.Data.Items.TestNetwork.Switches()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.switches = tmp
                    }
                    if let value = dict["VerifiedRouteRevision"] as? Int64 {
                        self.verifiedRouteRevision = value
                    }
                }
            }
            public var customerVpcId: String?

            public var customerVpcRegion: String?

            public var description_: String?

            public var name: String?

            public var regionId: String?

            public var runtimeStatus: String?

            public var testNetwork: ListWorkspacesResponseBody.Data.Items.TestNetwork?

            public var workspaceId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.testNetwork?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.customerVpcId != nil {
                    map["CustomerVpcId"] = self.customerVpcId!
                }
                if self.customerVpcRegion != nil {
                    map["CustomerVpcRegion"] = self.customerVpcRegion!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.regionId != nil {
                    map["RegionId"] = self.regionId!
                }
                if self.runtimeStatus != nil {
                    map["RuntimeStatus"] = self.runtimeStatus!
                }
                if self.testNetwork != nil {
                    map["TestNetwork"] = self.testNetwork?.toMap()
                }
                if self.workspaceId != nil {
                    map["WorkspaceId"] = self.workspaceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CustomerVpcId"] as? String {
                    self.customerVpcId = value
                }
                if let value = dict["CustomerVpcRegion"] as? String {
                    self.customerVpcRegion = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["RegionId"] as? String {
                    self.regionId = value
                }
                if let value = dict["RuntimeStatus"] as? String {
                    self.runtimeStatus = value
                }
                if let value = dict["TestNetwork"] as? [String: Any?] {
                    var model = ListWorkspacesResponseBody.Data.Items.TestNetwork()
                    model.fromMap(value)
                    self.testNetwork = model
                }
                if let value = dict["WorkspaceId"] as? String {
                    self.workspaceId = value
                }
            }
        }
        public var hasMore: Bool?

        public var items: [ListWorkspacesResponseBody.Data.Items]?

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
            if self.hasMore != nil {
                map["HasMore"] = self.hasMore!
            }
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
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["HasMore"] as? Bool {
                self.hasMore = value
            }
            if let value = dict["Items"] as? [Any?] {
                var tmp : [ListWorkspacesResponseBody.Data.Items] = []
                for v in value {
                    if v != nil {
                        var model = ListWorkspacesResponseBody.Data.Items()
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
        }
    }
    public var data: ListWorkspacesResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListWorkspacesResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class ListWorkspacesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListWorkspacesResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = ListWorkspacesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class StartSessionRunRequest : Tea.TeaModel {
    public class Message : Tea.TeaModel {
        public var messageId: String?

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
            if self.messageId != nil {
                map["MessageId"] = self.messageId!
            }
            if self.text != nil {
                map["Text"] = self.text!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["MessageId"] as? String {
                self.messageId = value
            }
            if let value = dict["Text"] as? String {
                self.text = value
            }
        }
    }
    public class Resources : Tea.TeaModel {
        public class Attachments : Tea.TeaModel {
            public var uploadId: String?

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
                if self.uploadId != nil {
                    map["UploadId"] = self.uploadId!
                }
                if self.usage != nil {
                    map["Usage"] = self.usage!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["UploadId"] as? String {
                    self.uploadId = value
                }
                if let value = dict["Usage"] as? String {
                    self.usage = value
                }
            }
        }
        public class KnowledgeRefs : Tea.TeaModel {
            public var directoryPath: String?

            public var fileId: String?

            public var knowledgeBaseId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.directoryPath != nil {
                    map["DirectoryPath"] = self.directoryPath!
                }
                if self.fileId != nil {
                    map["FileId"] = self.fileId!
                }
                if self.knowledgeBaseId != nil {
                    map["KnowledgeBaseId"] = self.knowledgeBaseId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DirectoryPath"] as? String {
                    self.directoryPath = value
                }
                if let value = dict["FileId"] as? String {
                    self.fileId = value
                }
                if let value = dict["KnowledgeBaseId"] as? String {
                    self.knowledgeBaseId = value
                }
            }
        }
        public class TestObjectRefs : Tea.TeaModel {
            public class Selection : Tea.TeaModel {
                public class FeatureRevisions : Tea.TeaModel {
                    public var featureId: String?

                    public var revision: Int64?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.featureId != nil {
                            map["FeatureId"] = self.featureId!
                        }
                        if self.revision != nil {
                            map["Revision"] = self.revision!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["FeatureId"] as? String {
                            self.featureId = value
                        }
                        if let value = dict["Revision"] as? Int64 {
                            self.revision = value
                        }
                    }
                }
                public var featureIds: [String]?

                public var featureRevisions: [StartSessionRunRequest.Resources.TestObjectRefs.Selection.FeatureRevisions]?

                public var mode: String?

                public var moduleIds: [String]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.featureIds != nil {
                        map["FeatureIds"] = self.featureIds!
                    }
                    if self.featureRevisions != nil {
                        var tmp : [Any] = []
                        for k in self.featureRevisions! {
                            tmp.append(k.toMap())
                        }
                        map["FeatureRevisions"] = tmp
                    }
                    if self.mode != nil {
                        map["Mode"] = self.mode!
                    }
                    if self.moduleIds != nil {
                        map["ModuleIds"] = self.moduleIds!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["FeatureIds"] as? [String] {
                        self.featureIds = value
                    }
                    if let value = dict["FeatureRevisions"] as? [Any?] {
                        var tmp : [StartSessionRunRequest.Resources.TestObjectRefs.Selection.FeatureRevisions] = []
                        for v in value {
                            if v != nil {
                                var model = StartSessionRunRequest.Resources.TestObjectRefs.Selection.FeatureRevisions()
                                if v != nil {
                                    model.fromMap(v as? [String: Any?])
                                }
                                tmp.append(model)
                            }
                        }
                        self.featureRevisions = tmp
                    }
                    if let value = dict["Mode"] as? String {
                        self.mode = value
                    }
                    if let value = dict["ModuleIds"] as? [String] {
                        self.moduleIds = value
                    }
                }
            }
            public var digest: String?

            public var id: String?

            public var objectType: String?

            public var refType: String?

            public var revision: Int64?

            public var selection: StartSessionRunRequest.Resources.TestObjectRefs.Selection?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.selection?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.digest != nil {
                    map["Digest"] = self.digest!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.objectType != nil {
                    map["ObjectType"] = self.objectType!
                }
                if self.refType != nil {
                    map["RefType"] = self.refType!
                }
                if self.revision != nil {
                    map["Revision"] = self.revision!
                }
                if self.selection != nil {
                    map["Selection"] = self.selection?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Digest"] as? String {
                    self.digest = value
                }
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["ObjectType"] as? String {
                    self.objectType = value
                }
                if let value = dict["RefType"] as? String {
                    self.refType = value
                }
                if let value = dict["Revision"] as? Int64 {
                    self.revision = value
                }
                if let value = dict["Selection"] as? [String: Any?] {
                    var model = StartSessionRunRequest.Resources.TestObjectRefs.Selection()
                    model.fromMap(value)
                    self.selection = model
                }
            }
        }
        public var attachments: [StartSessionRunRequest.Resources.Attachments]?

        public var knowledgeRefs: [StartSessionRunRequest.Resources.KnowledgeRefs]?

        public var testObjectRefs: [StartSessionRunRequest.Resources.TestObjectRefs]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.attachments != nil {
                var tmp : [Any] = []
                for k in self.attachments! {
                    tmp.append(k.toMap())
                }
                map["Attachments"] = tmp
            }
            if self.knowledgeRefs != nil {
                var tmp : [Any] = []
                for k in self.knowledgeRefs! {
                    tmp.append(k.toMap())
                }
                map["KnowledgeRefs"] = tmp
            }
            if self.testObjectRefs != nil {
                var tmp : [Any] = []
                for k in self.testObjectRefs! {
                    tmp.append(k.toMap())
                }
                map["TestObjectRefs"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Attachments"] as? [Any?] {
                var tmp : [StartSessionRunRequest.Resources.Attachments] = []
                for v in value {
                    if v != nil {
                        var model = StartSessionRunRequest.Resources.Attachments()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.attachments = tmp
            }
            if let value = dict["KnowledgeRefs"] as? [Any?] {
                var tmp : [StartSessionRunRequest.Resources.KnowledgeRefs] = []
                for v in value {
                    if v != nil {
                        var model = StartSessionRunRequest.Resources.KnowledgeRefs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.knowledgeRefs = tmp
            }
            if let value = dict["TestObjectRefs"] as? [Any?] {
                var tmp : [StartSessionRunRequest.Resources.TestObjectRefs] = []
                for v in value {
                    if v != nil {
                        var model = StartSessionRunRequest.Resources.TestObjectRefs()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.testObjectRefs = tmp
            }
        }
    }
    public class Resume : Tea.TeaModel {
        public class TargetTaskRef : Tea.TeaModel {
            public var businessTaskId: String?

            public var id: String?

            public var sessionId: String?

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
                if self.businessTaskId != nil {
                    map["BusinessTaskId"] = self.businessTaskId!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.sessionId != nil {
                    map["SessionId"] = self.sessionId!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BusinessTaskId"] as? String {
                    self.businessTaskId = value
                }
                if let value = dict["Id"] as? String {
                    self.id = value
                }
                if let value = dict["SessionId"] as? String {
                    self.sessionId = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var interruptId: String?

        public var payload: [String: Any]?

        public var status: String?

        public var targetTaskRef: StartSessionRunRequest.Resume.TargetTaskRef?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.targetTaskRef?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.interruptId != nil {
                map["InterruptId"] = self.interruptId!
            }
            if self.payload != nil {
                map["Payload"] = self.payload!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.targetTaskRef != nil {
                map["TargetTaskRef"] = self.targetTaskRef?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["InterruptId"] as? String {
                self.interruptId = value
            }
            if let value = dict["Payload"] as? [String: Any] {
                self.payload = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["TargetTaskRef"] as? [String: Any?] {
                var model = StartSessionRunRequest.Resume.TargetTaskRef()
                model.fromMap(value)
                self.targetTaskRef = model
            }
        }
    }
    public var message: StartSessionRunRequest.Message?

    public var resources: StartSessionRunRequest.Resources?

    public var resume: StartSessionRunRequest.Resume?

    public var runId: String?

    public var sessionId: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.message?.validate()
        try self.resources?.validate()
        try self.resume?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.message != nil {
            map["Message"] = self.message?.toMap()
        }
        if self.resources != nil {
            map["Resources"] = self.resources?.toMap()
        }
        if self.resume != nil {
            map["Resume"] = self.resume?.toMap()
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Message"] as? [String: Any?] {
            var model = StartSessionRunRequest.Message()
            model.fromMap(value)
            self.message = model
        }
        if let value = dict["Resources"] as? [String: Any?] {
            var model = StartSessionRunRequest.Resources()
            model.fromMap(value)
            self.resources = model
        }
        if let value = dict["Resume"] as? [String: Any?] {
            var model = StartSessionRunRequest.Resume()
            model.fromMap(value)
            self.resume = model
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class StartSessionRunShrinkRequest : Tea.TeaModel {
    public var messageShrink: String?

    public var resourcesShrink: String?

    public var resumeShrink: String?

    public var runId: String?

    public var sessionId: String?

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
        if self.messageShrink != nil {
            map["Message"] = self.messageShrink!
        }
        if self.resourcesShrink != nil {
            map["Resources"] = self.resourcesShrink!
        }
        if self.resumeShrink != nil {
            map["Resume"] = self.resumeShrink!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Message"] as? String {
            self.messageShrink = value
        }
        if let value = dict["Resources"] as? String {
            self.resourcesShrink = value
        }
        if let value = dict["Resume"] as? String {
            self.resumeShrink = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class StartSessionRunResponseBody : Tea.TeaModel {
    public class Event : Tea.TeaModel {
        public class Messages : Tea.TeaModel {
            public class Metadata : Tea.TeaModel {
                public class RuntimeInput : Tea.TeaModel {
                    public var inputId: String?

                    public var ordinal: Int64?

                    public var reply: String?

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
                        if self.inputId != nil {
                            map["inputId"] = self.inputId!
                        }
                        if self.ordinal != nil {
                            map["ordinal"] = self.ordinal!
                        }
                        if self.reply != nil {
                            map["reply"] = self.reply!
                        }
                        if self.status != nil {
                            map["status"] = self.status!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["inputId"] as? String {
                            self.inputId = value
                        }
                        if let value = dict["ordinal"] as? Int64 {
                            self.ordinal = value
                        }
                        if let value = dict["reply"] as? String {
                            self.reply = value
                        }
                        if let value = dict["status"] as? String {
                            self.status = value
                        }
                    }
                }
                public var runtimeInput: StartSessionRunResponseBody.Event.Messages.Metadata.RuntimeInput?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.runtimeInput?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.runtimeInput != nil {
                        map["runtimeInput"] = self.runtimeInput?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["runtimeInput"] as? [String: Any?] {
                        var model = StartSessionRunResponseBody.Event.Messages.Metadata.RuntimeInput()
                        model.fromMap(value)
                        self.runtimeInput = model
                    }
                }
            }
            public var content: String?

            public var id: String?

            public var metadata: StartSessionRunResponseBody.Event.Messages.Metadata?

            public var role: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.metadata?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.content != nil {
                    map["content"] = self.content!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.metadata != nil {
                    map["metadata"] = self.metadata?.toMap()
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
                if let value = dict["id"] as? String {
                    self.id = value
                }
                if let value = dict["metadata"] as? [String: Any?] {
                    var model = StartSessionRunResponseBody.Event.Messages.Metadata()
                    model.fromMap(value)
                    self.metadata = model
                }
                if let value = dict["role"] as? String {
                    self.role = value
                }
            }
        }
        public class Outcome : Tea.TeaModel {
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
        public class Snapshot : Tea.TeaModel {
            public class PendingInterrupt : Tea.TeaModel {
                public class AuthorizationScope : Tea.TeaModel {
                    public var actions: [String]?

                    public var environment: String?

                    public var modificationAssets: [String]?

                    public var roundCount: Int64?

                    public var scopeTemplateDigest: String?

                    public var targetId: String?

                    public override init() {
                        super.init()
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
                        if self.environment != nil {
                            map["Environment"] = self.environment!
                        }
                        if self.modificationAssets != nil {
                            map["ModificationAssets"] = self.modificationAssets!
                        }
                        if self.roundCount != nil {
                            map["RoundCount"] = self.roundCount!
                        }
                        if self.scopeTemplateDigest != nil {
                            map["ScopeTemplateDigest"] = self.scopeTemplateDigest!
                        }
                        if self.targetId != nil {
                            map["TargetId"] = self.targetId!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Actions"] as? [String] {
                            self.actions = value
                        }
                        if let value = dict["Environment"] as? String {
                            self.environment = value
                        }
                        if let value = dict["ModificationAssets"] as? [String] {
                            self.modificationAssets = value
                        }
                        if let value = dict["RoundCount"] as? Int64 {
                            self.roundCount = value
                        }
                        if let value = dict["ScopeTemplateDigest"] as? String {
                            self.scopeTemplateDigest = value
                        }
                        if let value = dict["TargetId"] as? String {
                            self.targetId = value
                        }
                    }
                }
                public class BusinessTaskRef : Tea.TeaModel {
                    public var id: String?

                    public var planRevision: Int64?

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
                            map["Id"] = self.id!
                        }
                        if self.planRevision != nil {
                            map["PlanRevision"] = self.planRevision!
                        }
                        if self.type != nil {
                            map["Type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["PlanRevision"] as? Int64 {
                            self.planRevision = value
                        }
                        if let value = dict["Type"] as? String {
                            self.type = value
                        }
                    }
                }
                public class ExecutionStrategy : Tea.TeaModel {
                    public var caseConcurrency: Int64?

                    public var timeoutSeconds: Double?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.caseConcurrency != nil {
                            map["CaseConcurrency"] = self.caseConcurrency!
                        }
                        if self.timeoutSeconds != nil {
                            map["TimeoutSeconds"] = self.timeoutSeconds!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["CaseConcurrency"] as? Int64 {
                            self.caseConcurrency = value
                        }
                        if let value = dict["TimeoutSeconds"] as? Double {
                            self.timeoutSeconds = value
                        }
                    }
                }
                public class TargetTaskRef : Tea.TeaModel {
                    public var businessTaskId: String?

                    public var id: String?

                    public var sessionId: String?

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
                        if self.businessTaskId != nil {
                            map["BusinessTaskId"] = self.businessTaskId!
                        }
                        if self.id != nil {
                            map["Id"] = self.id!
                        }
                        if self.sessionId != nil {
                            map["SessionId"] = self.sessionId!
                        }
                        if self.type != nil {
                            map["Type"] = self.type!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["BusinessTaskId"] as? String {
                            self.businessTaskId = value
                        }
                        if let value = dict["Id"] as? String {
                            self.id = value
                        }
                        if let value = dict["SessionId"] as? String {
                            self.sessionId = value
                        }
                        if let value = dict["Type"] as? String {
                            self.type = value
                        }
                    }
                }
                public var answerSchema: [String: Any]?

                public var authorizationScope: StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.AuthorizationScope?

                public var businessTaskRef: StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.BusinessTaskRef?

                public var decisionKind: String?

                public var description_: String?

                public var executionStrategy: StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.ExecutionStrategy?

                public var expiresAt: String?

                public var interruptId: String?

                public var planRevision: Int64?

                public var scopeDigest: String?

                public var scopeRevision: Int64?

                public var targetTaskRef: StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.TargetTaskRef?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.authorizationScope?.validate()
                    try self.businessTaskRef?.validate()
                    try self.executionStrategy?.validate()
                    try self.targetTaskRef?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.answerSchema != nil {
                        map["AnswerSchema"] = self.answerSchema!
                    }
                    if self.authorizationScope != nil {
                        map["AuthorizationScope"] = self.authorizationScope?.toMap()
                    }
                    if self.businessTaskRef != nil {
                        map["BusinessTaskRef"] = self.businessTaskRef?.toMap()
                    }
                    if self.decisionKind != nil {
                        map["DecisionKind"] = self.decisionKind!
                    }
                    if self.description_ != nil {
                        map["Description"] = self.description_!
                    }
                    if self.executionStrategy != nil {
                        map["ExecutionStrategy"] = self.executionStrategy?.toMap()
                    }
                    if self.expiresAt != nil {
                        map["ExpiresAt"] = self.expiresAt!
                    }
                    if self.interruptId != nil {
                        map["InterruptId"] = self.interruptId!
                    }
                    if self.planRevision != nil {
                        map["PlanRevision"] = self.planRevision!
                    }
                    if self.scopeDigest != nil {
                        map["ScopeDigest"] = self.scopeDigest!
                    }
                    if self.scopeRevision != nil {
                        map["ScopeRevision"] = self.scopeRevision!
                    }
                    if self.targetTaskRef != nil {
                        map["TargetTaskRef"] = self.targetTaskRef?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["AnswerSchema"] as? [String: Any] {
                        self.answerSchema = value
                    }
                    if let value = dict["AuthorizationScope"] as? [String: Any?] {
                        var model = StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.AuthorizationScope()
                        model.fromMap(value)
                        self.authorizationScope = model
                    }
                    if let value = dict["BusinessTaskRef"] as? [String: Any?] {
                        var model = StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.BusinessTaskRef()
                        model.fromMap(value)
                        self.businessTaskRef = model
                    }
                    if let value = dict["DecisionKind"] as? String {
                        self.decisionKind = value
                    }
                    if let value = dict["Description"] as? String {
                        self.description_ = value
                    }
                    if let value = dict["ExecutionStrategy"] as? [String: Any?] {
                        var model = StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.ExecutionStrategy()
                        model.fromMap(value)
                        self.executionStrategy = model
                    }
                    if let value = dict["ExpiresAt"] as? String {
                        self.expiresAt = value
                    }
                    if let value = dict["InterruptId"] as? String {
                        self.interruptId = value
                    }
                    if let value = dict["PlanRevision"] as? Int64 {
                        self.planRevision = value
                    }
                    if let value = dict["ScopeDigest"] as? String {
                        self.scopeDigest = value
                    }
                    if let value = dict["ScopeRevision"] as? Int64 {
                        self.scopeRevision = value
                    }
                    if let value = dict["TargetTaskRef"] as? [String: Any?] {
                        var model = StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt.TargetTaskRef()
                        model.fromMap(value)
                        self.targetTaskRef = model
                    }
                }
            }
            public var pendingInterrupt: StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.pendingInterrupt?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.pendingInterrupt != nil {
                    map["PendingInterrupt"] = self.pendingInterrupt?.toMap()
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["PendingInterrupt"] as? [String: Any?] {
                    var model = StartSessionRunResponseBody.Event.Snapshot.PendingInterrupt()
                    model.fromMap(value)
                    self.pendingInterrupt = model
                }
            }
        }
        public class Value : Tea.TeaModel {
            public var action: String?

            public override init() {
                super.init()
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
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["action"] as? String {
                    self.action = value
                }
            }
        }
        public var code: String?

        public var delta: String?

        public var message: String?

        public var messageId: String?

        public var messages: [StartSessionRunResponseBody.Event.Messages]?

        public var name: String?

        public var outcome: StartSessionRunResponseBody.Event.Outcome?

        public var protocolVersion: String?

        public var role: String?

        public var runId: String?

        public var snapshot: StartSessionRunResponseBody.Event.Snapshot?

        public var stepName: String?

        public var threadId: String?

        public var type: String?

        public var value: StartSessionRunResponseBody.Event.Value?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.outcome?.validate()
            try self.snapshot?.validate()
            try self.value?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.code != nil {
                map["code"] = self.code!
            }
            if self.delta != nil {
                map["delta"] = self.delta!
            }
            if self.message != nil {
                map["message"] = self.message!
            }
            if self.messageId != nil {
                map["messageId"] = self.messageId!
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
            if self.outcome != nil {
                map["outcome"] = self.outcome?.toMap()
            }
            if self.protocolVersion != nil {
                map["protocolVersion"] = self.protocolVersion!
            }
            if self.role != nil {
                map["role"] = self.role!
            }
            if self.runId != nil {
                map["runId"] = self.runId!
            }
            if self.snapshot != nil {
                map["snapshot"] = self.snapshot?.toMap()
            }
            if self.stepName != nil {
                map["stepName"] = self.stepName!
            }
            if self.threadId != nil {
                map["threadId"] = self.threadId!
            }
            if self.type != nil {
                map["type"] = self.type!
            }
            if self.value != nil {
                map["value"] = self.value?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["code"] as? String {
                self.code = value
            }
            if let value = dict["delta"] as? String {
                self.delta = value
            }
            if let value = dict["message"] as? String {
                self.message = value
            }
            if let value = dict["messageId"] as? String {
                self.messageId = value
            }
            if let value = dict["messages"] as? [Any?] {
                var tmp : [StartSessionRunResponseBody.Event.Messages] = []
                for v in value {
                    if v != nil {
                        var model = StartSessionRunResponseBody.Event.Messages()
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
            if let value = dict["outcome"] as? [String: Any?] {
                var model = StartSessionRunResponseBody.Event.Outcome()
                model.fromMap(value)
                self.outcome = model
            }
            if let value = dict["protocolVersion"] as? String {
                self.protocolVersion = value
            }
            if let value = dict["role"] as? String {
                self.role = value
            }
            if let value = dict["runId"] as? String {
                self.runId = value
            }
            if let value = dict["snapshot"] as? [String: Any?] {
                var model = StartSessionRunResponseBody.Event.Snapshot()
                model.fromMap(value)
                self.snapshot = model
            }
            if let value = dict["stepName"] as? String {
                self.stepName = value
            }
            if let value = dict["threadId"] as? String {
                self.threadId = value
            }
            if let value = dict["type"] as? String {
                self.type = value
            }
            if let value = dict["value"] as? [String: Any?] {
                var model = StartSessionRunResponseBody.Event.Value()
                model.fromMap(value)
                self.value = model
            }
        }
    }
    public var event: StartSessionRunResponseBody.Event?

    public var protocolVersion: String?

    public var requestId: String?

    public var runId: String?

    public var sequence: String?

    public var sessionId: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.event?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.event != nil {
            map["Event"] = self.event?.toMap()
        }
        if self.protocolVersion != nil {
            map["ProtocolVersion"] = self.protocolVersion!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sequence != nil {
            map["Sequence"] = self.sequence!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Event"] as? [String: Any?] {
            var model = StartSessionRunResponseBody.Event()
            model.fromMap(value)
            self.event = model
        }
        if let value = dict["ProtocolVersion"] as? String {
            self.protocolVersion = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["Sequence"] as? String {
            self.sequence = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class StartSessionRunResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: StartSessionRunResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = StartSessionRunResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SubmitSessionRunInputRequest : Tea.TeaModel {
    public class KnowledgeRefs : Tea.TeaModel {
        public var directoryPath: String?

        public var fileId: String?

        public var knowledgeBaseId: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.directoryPath != nil {
                map["DirectoryPath"] = self.directoryPath!
            }
            if self.fileId != nil {
                map["FileId"] = self.fileId!
            }
            if self.knowledgeBaseId != nil {
                map["KnowledgeBaseId"] = self.knowledgeBaseId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["DirectoryPath"] as? String {
                self.directoryPath = value
            }
            if let value = dict["FileId"] as? String {
                self.fileId = value
            }
            if let value = dict["KnowledgeBaseId"] as? String {
                self.knowledgeBaseId = value
            }
        }
    }
    public class Message : Tea.TeaModel {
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
            if self.text != nil {
                map["Text"] = self.text!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Text"] as? String {
                self.text = value
            }
        }
    }
    public var inputId: String?

    public var knowledgeRefs: [SubmitSessionRunInputRequest.KnowledgeRefs]?

    public var message: SubmitSessionRunInputRequest.Message?

    public var runId: String?

    public var sessionId: String?

    public var workspaceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.message?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.inputId != nil {
            map["InputId"] = self.inputId!
        }
        if self.knowledgeRefs != nil {
            var tmp : [Any] = []
            for k in self.knowledgeRefs! {
                tmp.append(k.toMap())
            }
            map["KnowledgeRefs"] = tmp
        }
        if self.message != nil {
            map["Message"] = self.message?.toMap()
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InputId"] as? String {
            self.inputId = value
        }
        if let value = dict["KnowledgeRefs"] as? [Any?] {
            var tmp : [SubmitSessionRunInputRequest.KnowledgeRefs] = []
            for v in value {
                if v != nil {
                    var model = SubmitSessionRunInputRequest.KnowledgeRefs()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.knowledgeRefs = tmp
        }
        if let value = dict["Message"] as? [String: Any?] {
            var model = SubmitSessionRunInputRequest.Message()
            model.fromMap(value)
            self.message = model
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class SubmitSessionRunInputShrinkRequest : Tea.TeaModel {
    public var inputId: String?

    public var knowledgeRefsShrink: String?

    public var messageShrink: String?

    public var runId: String?

    public var sessionId: String?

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
        if self.inputId != nil {
            map["InputId"] = self.inputId!
        }
        if self.knowledgeRefsShrink != nil {
            map["KnowledgeRefs"] = self.knowledgeRefsShrink!
        }
        if self.messageShrink != nil {
            map["Message"] = self.messageShrink!
        }
        if self.runId != nil {
            map["RunId"] = self.runId!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["InputId"] as? String {
            self.inputId = value
        }
        if let value = dict["KnowledgeRefs"] as? String {
            self.knowledgeRefsShrink = value
        }
        if let value = dict["Message"] as? String {
            self.messageShrink = value
        }
        if let value = dict["RunId"] as? String {
            self.runId = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class SubmitSessionRunInputResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var inputId: String?

        public var ordinal: Int64?

        public var runId: String?

        public var sessionId: String?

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
            if self.inputId != nil {
                map["InputId"] = self.inputId!
            }
            if self.ordinal != nil {
                map["Ordinal"] = self.ordinal!
            }
            if self.runId != nil {
                map["RunId"] = self.runId!
            }
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["InputId"] as? String {
                self.inputId = value
            }
            if let value = dict["Ordinal"] as? Int64 {
                self.ordinal = value
            }
            if let value = dict["RunId"] as? String {
                self.runId = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
        }
    }
    public var data: SubmitSessionRunInputResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = SubmitSessionRunInputResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SubmitSessionRunInputResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SubmitSessionRunInputResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = SubmitSessionRunInputResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateSessionRequest : Tea.TeaModel {
    public var archived: Bool?

    public var expectedLifecycleETag: String?

    public var sessionId: String?

    public var title: String?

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
        if self.archived != nil {
            map["Archived"] = self.archived!
        }
        if self.expectedLifecycleETag != nil {
            map["ExpectedLifecycleETag"] = self.expectedLifecycleETag!
        }
        if self.sessionId != nil {
            map["SessionId"] = self.sessionId!
        }
        if self.title != nil {
            map["Title"] = self.title!
        }
        if self.workspaceId != nil {
            map["WorkspaceId"] = self.workspaceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Archived"] as? Bool {
            self.archived = value
        }
        if let value = dict["ExpectedLifecycleETag"] as? String {
            self.expectedLifecycleETag = value
        }
        if let value = dict["SessionId"] as? String {
            self.sessionId = value
        }
        if let value = dict["Title"] as? String {
            self.title = value
        }
        if let value = dict["WorkspaceId"] as? String {
            self.workspaceId = value
        }
    }
}

public class UpdateSessionResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var archived: Bool?

        public var archivedAt: String?

        public var createdAt: String?

        public var lifecycleETag: String?

        public var revision: Int64?

        public var sessionId: String?

        public var title: String?

        public var updatedAt: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.archived != nil {
                map["Archived"] = self.archived!
            }
            if self.archivedAt != nil {
                map["ArchivedAt"] = self.archivedAt!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.lifecycleETag != nil {
                map["LifecycleETag"] = self.lifecycleETag!
            }
            if self.revision != nil {
                map["Revision"] = self.revision!
            }
            if self.sessionId != nil {
                map["SessionId"] = self.sessionId!
            }
            if self.title != nil {
                map["Title"] = self.title!
            }
            if self.updatedAt != nil {
                map["UpdatedAt"] = self.updatedAt!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Archived"] as? Bool {
                self.archived = value
            }
            if let value = dict["ArchivedAt"] as? String {
                self.archivedAt = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["LifecycleETag"] as? String {
                self.lifecycleETag = value
            }
            if let value = dict["Revision"] as? Int64 {
                self.revision = value
            }
            if let value = dict["SessionId"] as? String {
                self.sessionId = value
            }
            if let value = dict["Title"] as? String {
                self.title = value
            }
            if let value = dict["UpdatedAt"] as? String {
                self.updatedAt = value
            }
        }
    }
    public var data: UpdateSessionResponseBody.Data?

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
        if self.data != nil {
            map["Data"] = self.data?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Data"] as? [String: Any?] {
            var model = UpdateSessionResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpdateSessionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateSessionResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = UpdateSessionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
