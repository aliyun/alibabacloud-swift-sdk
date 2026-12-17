import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class CustomerNoteCreateRequest : Tea.TeaModel {
    public var contactInformation: String?

    public var contactName: String?

    public var customerName: String?

    public var customerUid: String?

    public var noteContent: String?

    public var touchDate: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.contactInformation != nil {
            map["ContactInformation"] = self.contactInformation!
        }
        if self.contactName != nil {
            map["ContactName"] = self.contactName!
        }
        if self.customerName != nil {
            map["CustomerName"] = self.customerName!
        }
        if self.customerUid != nil {
            map["CustomerUid"] = self.customerUid!
        }
        if self.noteContent != nil {
            map["NoteContent"] = self.noteContent!
        }
        if self.touchDate != nil {
            map["TouchDate"] = self.touchDate!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactInformation"] as? String {
            self.contactInformation = value
        }
        if let value = dict["ContactName"] as? String {
            self.contactName = value
        }
        if let value = dict["CustomerName"] as? String {
            self.customerName = value
        }
        if let value = dict["CustomerUid"] as? String {
            self.customerUid = value
        }
        if let value = dict["NoteContent"] as? String {
            self.noteContent = value
        }
        if let value = dict["TouchDate"] as? Int64 {
            self.touchDate = value
        }
    }
}

public class CustomerNoteCreateResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: Int64?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? Int64 {
            self.data = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CustomerNoteCreateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomerNoteCreateResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CustomerNoteCreateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CustomerNoteEditRequest : Tea.TeaModel {
    public var contactInformation: String?

    public var contactName: String?

    public var noteContent: String?

    public var noteId: Int64?

    public var touchDate: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.contactInformation != nil {
            map["ContactInformation"] = self.contactInformation!
        }
        if self.contactName != nil {
            map["ContactName"] = self.contactName!
        }
        if self.noteContent != nil {
            map["NoteContent"] = self.noteContent!
        }
        if self.noteId != nil {
            map["NoteId"] = self.noteId!
        }
        if self.touchDate != nil {
            map["TouchDate"] = self.touchDate!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ContactInformation"] as? String {
            self.contactInformation = value
        }
        if let value = dict["ContactName"] as? String {
            self.contactName = value
        }
        if let value = dict["NoteContent"] as? String {
            self.noteContent = value
        }
        if let value = dict["NoteId"] as? Int64 {
            self.noteId = value
        }
        if let value = dict["TouchDate"] as? Int64 {
            self.touchDate = value
        }
    }
}

public class CustomerNoteEditResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var code: String?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CustomerNoteEditResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomerNoteEditResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CustomerNoteEditResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CustomerNoteListRequest : Tea.TeaModel {
    public var customerUid: String?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerUid != nil {
            map["CustomerUid"] = self.customerUid!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerUid"] as? String {
            self.customerUid = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class CustomerNoteListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public var contactName: String?

            public var creator: Int64?

            public var creatorName: String?

            public var gmtCreate: String?

            public var noteContent: String?

            public var noteId: Int64?

            public var noteType: String?

            public var noteTypeLabel: String?

            public var touchDate: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.contactName != nil {
                    map["ContactName"] = self.contactName!
                }
                if self.creator != nil {
                    map["Creator"] = self.creator!
                }
                if self.creatorName != nil {
                    map["CreatorName"] = self.creatorName!
                }
                if self.gmtCreate != nil {
                    map["GmtCreate"] = self.gmtCreate!
                }
                if self.noteContent != nil {
                    map["NoteContent"] = self.noteContent!
                }
                if self.noteId != nil {
                    map["NoteId"] = self.noteId!
                }
                if self.noteType != nil {
                    map["NoteType"] = self.noteType!
                }
                if self.noteTypeLabel != nil {
                    map["NoteTypeLabel"] = self.noteTypeLabel!
                }
                if self.touchDate != nil {
                    map["TouchDate"] = self.touchDate!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ContactName"] as? String {
                    self.contactName = value
                }
                if let value = dict["Creator"] as? Int64 {
                    self.creator = value
                }
                if let value = dict["CreatorName"] as? String {
                    self.creatorName = value
                }
                if let value = dict["GmtCreate"] as? String {
                    self.gmtCreate = value
                }
                if let value = dict["NoteContent"] as? String {
                    self.noteContent = value
                }
                if let value = dict["NoteId"] as? Int64 {
                    self.noteId = value
                }
                if let value = dict["NoteType"] as? String {
                    self.noteType = value
                }
                if let value = dict["NoteTypeLabel"] as? String {
                    self.noteTypeLabel = value
                }
                if let value = dict["TouchDate"] as? String {
                    self.touchDate = value
                }
            }
        }
        public class PageInfo : Tea.TeaModel {
            public var page: Int32?

            public var pageSize: Int32?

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
                if self.page != nil {
                    map["Page"] = self.page!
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
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
                if let value = dict["PageSize"] as? Int32 {
                    self.pageSize = value
                }
                if let value = dict["Total"] as? Int32 {
                    self.total = value
                }
            }
        }
        public var accessDeniedDetail: String?

        public var code: String?

        public var data: [CustomerNoteListResponseBody.Data.Data]?

        public var httpStatusCode: Int32?

        public var message: String?

        public var msg: String?

        public var pageInfo: CustomerNoteListResponseBody.Data.PageInfo?

        public var pageNo: Int32?

        public var pageSize: Int32?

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
            try self.pageInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessDeniedDetail != nil {
                map["AccessDeniedDetail"] = self.accessDeniedDetail!
            }
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.httpStatusCode != nil {
                map["HttpStatusCode"] = self.httpStatusCode!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.msg != nil {
                map["Msg"] = self.msg!
            }
            if self.pageInfo != nil {
                map["PageInfo"] = self.pageInfo?.toMap()
            }
            if self.pageNo != nil {
                map["PageNo"] = self.pageNo!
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
            if let value = dict["AccessDeniedDetail"] as? String {
                self.accessDeniedDetail = value
            }
            if let value = dict["Code"] as? String {
                self.code = value
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [CustomerNoteListResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = CustomerNoteListResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["HttpStatusCode"] as? Int32 {
                self.httpStatusCode = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["Msg"] as? String {
                self.msg = value
            }
            if let value = dict["PageInfo"] as? [String: Any?] {
                var model = CustomerNoteListResponseBody.Data.PageInfo()
                model.fromMap(value)
                self.pageInfo = model
            }
            if let value = dict["PageNo"] as? Int32 {
                self.pageNo = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["RequestId"] as? String {
                self.requestId = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: CustomerNoteListResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CustomerNoteListResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CustomerNoteListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomerNoteListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CustomerNoteListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CustomerNoteListDetailRequest : Tea.TeaModel {
    public var noteId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.noteId != nil {
            map["NoteId"] = self.noteId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NoteId"] as? Int64 {
            self.noteId = value
        }
    }
}

public class CustomerNoteListDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Attachment : Tea.TeaModel {
            public var downloadUrl: String?

            public var id: Int64?

            public var name: String?

            public var signature: String?

            public var size: Int64?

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
                if self.downloadUrl != nil {
                    map["DownloadUrl"] = self.downloadUrl!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.signature != nil {
                    map["Signature"] = self.signature!
                }
                if self.size != nil {
                    map["Size"] = self.size!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["DownloadUrl"] as? String {
                    self.downloadUrl = value
                }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Signature"] as? String {
                    self.signature = value
                }
                if let value = dict["Size"] as? Int64 {
                    self.size = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
            }
        }
        public var aiResult: String?

        public var attachment: [CustomerNoteListDetailResponseBody.Data.Attachment]?

        public var contactInformation: String?

        public var contactName: String?

        public var creator: Int64?

        public var creatorName: String?

        public var customerName: String?

        public var customerUid: Int64?

        public var gmtCreate: String?

        public var noteContent: String?

        public var noteId: Int64?

        public var noteType: String?

        public var noteTypeLabel: String?

        public var touchDate: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.aiResult != nil {
                map["AiResult"] = self.aiResult!
            }
            if self.attachment != nil {
                var tmp : [Any] = []
                for k in self.attachment! {
                    tmp.append(k.toMap())
                }
                map["Attachment"] = tmp
            }
            if self.contactInformation != nil {
                map["ContactInformation"] = self.contactInformation!
            }
            if self.contactName != nil {
                map["ContactName"] = self.contactName!
            }
            if self.creator != nil {
                map["Creator"] = self.creator!
            }
            if self.creatorName != nil {
                map["CreatorName"] = self.creatorName!
            }
            if self.customerName != nil {
                map["CustomerName"] = self.customerName!
            }
            if self.customerUid != nil {
                map["CustomerUid"] = self.customerUid!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.noteContent != nil {
                map["NoteContent"] = self.noteContent!
            }
            if self.noteId != nil {
                map["NoteId"] = self.noteId!
            }
            if self.noteType != nil {
                map["NoteType"] = self.noteType!
            }
            if self.noteTypeLabel != nil {
                map["NoteTypeLabel"] = self.noteTypeLabel!
            }
            if self.touchDate != nil {
                map["TouchDate"] = self.touchDate!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AiResult"] as? String {
                self.aiResult = value
            }
            if let value = dict["Attachment"] as? [Any?] {
                var tmp : [CustomerNoteListDetailResponseBody.Data.Attachment] = []
                for v in value {
                    if v != nil {
                        var model = CustomerNoteListDetailResponseBody.Data.Attachment()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.attachment = tmp
            }
            if let value = dict["ContactInformation"] as? String {
                self.contactInformation = value
            }
            if let value = dict["ContactName"] as? String {
                self.contactName = value
            }
            if let value = dict["Creator"] as? Int64 {
                self.creator = value
            }
            if let value = dict["CreatorName"] as? String {
                self.creatorName = value
            }
            if let value = dict["CustomerName"] as? String {
                self.customerName = value
            }
            if let value = dict["CustomerUid"] as? Int64 {
                self.customerUid = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["NoteContent"] as? String {
                self.noteContent = value
            }
            if let value = dict["NoteId"] as? Int64 {
                self.noteId = value
            }
            if let value = dict["NoteType"] as? String {
                self.noteType = value
            }
            if let value = dict["NoteTypeLabel"] as? String {
                self.noteTypeLabel = value
            }
            if let value = dict["TouchDate"] as? String {
                self.touchDate = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: CustomerNoteListDetailResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = CustomerNoteListDetailResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class CustomerNoteListDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CustomerNoteListDetailResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = CustomerNoteListDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetBillDetailFileListRequest : Tea.TeaModel {
    public var billMonth: String?

    public var ossAccessKeyId: String?

    public var ossAccessKeySecret: String?

    public var ossBucketName: String?

    public var ossEndpoint: String?

    public var ossRegion: String?

    public var ossSecurityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.billMonth != nil {
            map["BillMonth"] = self.billMonth!
        }
        if self.ossAccessKeyId != nil {
            map["OssAccessKeyId"] = self.ossAccessKeyId!
        }
        if self.ossAccessKeySecret != nil {
            map["OssAccessKeySecret"] = self.ossAccessKeySecret!
        }
        if self.ossBucketName != nil {
            map["OssBucketName"] = self.ossBucketName!
        }
        if self.ossEndpoint != nil {
            map["OssEndpoint"] = self.ossEndpoint!
        }
        if self.ossRegion != nil {
            map["OssRegion"] = self.ossRegion!
        }
        if self.ossSecurityToken != nil {
            map["OssSecurityToken"] = self.ossSecurityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BillMonth"] as? String {
            self.billMonth = value
        }
        if let value = dict["OssAccessKeyId"] as? String {
            self.ossAccessKeyId = value
        }
        if let value = dict["OssAccessKeySecret"] as? String {
            self.ossAccessKeySecret = value
        }
        if let value = dict["OssBucketName"] as? String {
            self.ossBucketName = value
        }
        if let value = dict["OssEndpoint"] as? String {
            self.ossEndpoint = value
        }
        if let value = dict["OssRegion"] as? String {
            self.ossRegion = value
        }
        if let value = dict["OssSecurityToken"] as? String {
            self.ossSecurityToken = value
        }
    }
}

public class GetBillDetailFileListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var billMonth: String?

        public var fileName: String?

        public var fileUrl: String?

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
            if self.billMonth != nil {
                map["BillMonth"] = self.billMonth!
            }
            if self.fileName != nil {
                map["FileName"] = self.fileName!
            }
            if self.fileUrl != nil {
                map["FileUrl"] = self.fileUrl!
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
            if let value = dict["BillMonth"] as? String {
                self.billMonth = value
            }
            if let value = dict["FileName"] as? String {
                self.fileName = value
            }
            if let value = dict["FileUrl"] as? String {
                self.fileUrl = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var code: String?

    public var data: [GetBillDetailFileListResponseBody.Data]?

    public var message: String?

    public var msg: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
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
        if let value = dict["Data"] as? [Any?] {
            var tmp : [GetBillDetailFileListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetBillDetailFileListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class GetBillDetailFileListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetBillDetailFileListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetBillDetailFileListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCommissionDetailFileListRequest : Tea.TeaModel {
    public var billMonth: String?

    public var ossAccessKeyId: String?

    public var ossAccessKeySecret: String?

    public var ossBucketName: String?

    public var ossEndpoint: String?

    public var ossRegion: String?

    public var ossSecurityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.billMonth != nil {
            map["BillMonth"] = self.billMonth!
        }
        if self.ossAccessKeyId != nil {
            map["OssAccessKeyId"] = self.ossAccessKeyId!
        }
        if self.ossAccessKeySecret != nil {
            map["OssAccessKeySecret"] = self.ossAccessKeySecret!
        }
        if self.ossBucketName != nil {
            map["OssBucketName"] = self.ossBucketName!
        }
        if self.ossEndpoint != nil {
            map["OssEndpoint"] = self.ossEndpoint!
        }
        if self.ossRegion != nil {
            map["OssRegion"] = self.ossRegion!
        }
        if self.ossSecurityToken != nil {
            map["OssSecurityToken"] = self.ossSecurityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BillMonth"] as? String {
            self.billMonth = value
        }
        if let value = dict["OssAccessKeyId"] as? String {
            self.ossAccessKeyId = value
        }
        if let value = dict["OssAccessKeySecret"] as? String {
            self.ossAccessKeySecret = value
        }
        if let value = dict["OssBucketName"] as? String {
            self.ossBucketName = value
        }
        if let value = dict["OssEndpoint"] as? String {
            self.ossEndpoint = value
        }
        if let value = dict["OssRegion"] as? String {
            self.ossRegion = value
        }
        if let value = dict["OssSecurityToken"] as? String {
            self.ossSecurityToken = value
        }
    }
}

public class GetCommissionDetailFileListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class FileList : Tea.TeaModel {
            public var bucketSyncStatus: String?

            public var commissionPolicyName: String?

            public var fileName: String?

            public var fileType: String?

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
                if self.bucketSyncStatus != nil {
                    map["BucketSyncStatus"] = self.bucketSyncStatus!
                }
                if self.commissionPolicyName != nil {
                    map["CommissionPolicyName"] = self.commissionPolicyName!
                }
                if self.fileName != nil {
                    map["FileName"] = self.fileName!
                }
                if self.fileType != nil {
                    map["FileType"] = self.fileType!
                }
                if self.fileUrl != nil {
                    map["FileUrl"] = self.fileUrl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BucketSyncStatus"] as? String {
                    self.bucketSyncStatus = value
                }
                if let value = dict["CommissionPolicyName"] as? String {
                    self.commissionPolicyName = value
                }
                if let value = dict["FileName"] as? String {
                    self.fileName = value
                }
                if let value = dict["FileType"] as? String {
                    self.fileType = value
                }
                if let value = dict["FileUrl"] as? String {
                    self.fileUrl = value
                }
            }
        }
        public var billMonth: String?

        public var fileList: [GetCommissionDetailFileListResponseBody.Data.FileList]?

        public var partnerUid: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.billMonth != nil {
                map["BillMonth"] = self.billMonth!
            }
            if self.fileList != nil {
                var tmp : [Any] = []
                for k in self.fileList! {
                    tmp.append(k.toMap())
                }
                map["FileList"] = tmp
            }
            if self.partnerUid != nil {
                map["PartnerUid"] = self.partnerUid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BillMonth"] as? String {
                self.billMonth = value
            }
            if let value = dict["FileList"] as? [Any?] {
                var tmp : [GetCommissionDetailFileListResponseBody.Data.FileList] = []
                for v in value {
                    if v != nil {
                        var model = GetCommissionDetailFileListResponseBody.Data.FileList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.fileList = tmp
            }
            if let value = dict["PartnerUid"] as? String {
                self.partnerUid = value
            }
        }
    }
    public var code: String?

    public var data: GetCommissionDetailFileListResponseBody.Data?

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
            var model = GetCommissionDetailFileListResponseBody.Data()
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

public class GetCommissionDetailFileListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCommissionDetailFileListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCommissionDetailFileListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCustomerBasicDetailRequest : Tea.TeaModel {
    public var businessRelationType: Int32?

    public var customerPk: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.customerPk != nil {
            map["CustomerPk"] = self.customerPk!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CustomerPk"] as? Int64 {
            self.customerPk = value
        }
    }
}

public class GetCustomerBasicDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var associationTime: Int64?

        public var businessRelationType: Int32?

        public var customerAccount: String?

        public var customerClassification: String?

        public var customerPk: Int64?

        public var customerRebateType: Int32?

        public var email: String?

        public var globalConsumptionTag: String?

        public var maasConsumptionTag: String?

        public var paymentNotificationStatus: Int32?

        public var phone: String?

        public var realName: String?

        public var remark: String?

        public var reportType: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.associationTime != nil {
                map["AssociationTime"] = self.associationTime!
            }
            if self.businessRelationType != nil {
                map["BusinessRelationType"] = self.businessRelationType!
            }
            if self.customerAccount != nil {
                map["CustomerAccount"] = self.customerAccount!
            }
            if self.customerClassification != nil {
                map["CustomerClassification"] = self.customerClassification!
            }
            if self.customerPk != nil {
                map["CustomerPk"] = self.customerPk!
            }
            if self.customerRebateType != nil {
                map["CustomerRebateType"] = self.customerRebateType!
            }
            if self.email != nil {
                map["Email"] = self.email!
            }
            if self.globalConsumptionTag != nil {
                map["GlobalConsumptionTag"] = self.globalConsumptionTag!
            }
            if self.maasConsumptionTag != nil {
                map["MaasConsumptionTag"] = self.maasConsumptionTag!
            }
            if self.paymentNotificationStatus != nil {
                map["PaymentNotificationStatus"] = self.paymentNotificationStatus!
            }
            if self.phone != nil {
                map["Phone"] = self.phone!
            }
            if self.realName != nil {
                map["RealName"] = self.realName!
            }
            if self.remark != nil {
                map["Remark"] = self.remark!
            }
            if self.reportType != nil {
                map["ReportType"] = self.reportType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AssociationTime"] as? Int64 {
                self.associationTime = value
            }
            if let value = dict["BusinessRelationType"] as? Int32 {
                self.businessRelationType = value
            }
            if let value = dict["CustomerAccount"] as? String {
                self.customerAccount = value
            }
            if let value = dict["CustomerClassification"] as? String {
                self.customerClassification = value
            }
            if let value = dict["CustomerPk"] as? Int64 {
                self.customerPk = value
            }
            if let value = dict["CustomerRebateType"] as? Int32 {
                self.customerRebateType = value
            }
            if let value = dict["Email"] as? String {
                self.email = value
            }
            if let value = dict["GlobalConsumptionTag"] as? String {
                self.globalConsumptionTag = value
            }
            if let value = dict["MaasConsumptionTag"] as? String {
                self.maasConsumptionTag = value
            }
            if let value = dict["PaymentNotificationStatus"] as? Int32 {
                self.paymentNotificationStatus = value
            }
            if let value = dict["Phone"] as? String {
                self.phone = value
            }
            if let value = dict["RealName"] as? String {
                self.realName = value
            }
            if let value = dict["Remark"] as? String {
                self.remark = value
            }
            if let value = dict["ReportType"] as? Int32 {
                self.reportType = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: GetCustomerBasicDetailResponseBody.Data?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetCustomerBasicDetailResponseBody.Data()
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

public class GetCustomerBasicDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCustomerBasicDetailResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCustomerBasicDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCustomerInvitationListRequest : Tea.TeaModel {
    public var recordId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.recordId != nil {
            map["RecordId"] = self.recordId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RecordId"] as? Int64 {
            self.recordId = value
        }
    }
}

public class GetCustomerInvitationListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var cancellationTime: Int64?

        public var cancelledBy: String?

        public var customerRebateType: Int32?

        public var invitationEmail: String?

        public var invitationId: Int64?

        public var invitationStatus: Int32?

        public var nickname: String?

        public var recordId: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cancellationTime != nil {
                map["CancellationTime"] = self.cancellationTime!
            }
            if self.cancelledBy != nil {
                map["CancelledBy"] = self.cancelledBy!
            }
            if self.customerRebateType != nil {
                map["CustomerRebateType"] = self.customerRebateType!
            }
            if self.invitationEmail != nil {
                map["InvitationEmail"] = self.invitationEmail!
            }
            if self.invitationId != nil {
                map["InvitationId"] = self.invitationId!
            }
            if self.invitationStatus != nil {
                map["InvitationStatus"] = self.invitationStatus!
            }
            if self.nickname != nil {
                map["Nickname"] = self.nickname!
            }
            if self.recordId != nil {
                map["RecordId"] = self.recordId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CancellationTime"] as? Int64 {
                self.cancellationTime = value
            }
            if let value = dict["CancelledBy"] as? String {
                self.cancelledBy = value
            }
            if let value = dict["CustomerRebateType"] as? Int32 {
                self.customerRebateType = value
            }
            if let value = dict["InvitationEmail"] as? String {
                self.invitationEmail = value
            }
            if let value = dict["InvitationId"] as? Int64 {
                self.invitationId = value
            }
            if let value = dict["InvitationStatus"] as? Int32 {
                self.invitationStatus = value
            }
            if let value = dict["Nickname"] as? String {
                self.nickname = value
            }
            if let value = dict["RecordId"] as? Int64 {
                self.recordId = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: [GetCustomerInvitationListResponseBody.Data]?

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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [GetCustomerInvitationListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetCustomerInvitationListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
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

public class GetCustomerInvitationListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCustomerInvitationListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCustomerInvitationListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCustomerListRequest : Tea.TeaModel {
    public var businessRelationType: Int32?

    public var cashBalanceMax: Double?

    public var cashBalanceMin: Double?

    public var customerAccount: String?

    public var customerClassification: String?

    public var customerPk: Int64?

    public var customerRebateType: Int32?

    public var globalConsumptionTag: [String]?

    public var isNewCustomer: Int32?

    public var maasConsumptionTag: [String]?

    public var maasLibraryType: Int32?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var paymentNotificationStatus: Int32?

    public var pendingInvoiceAmountMax: Double?

    public var pendingInvoiceAmountMin: Double?

    public var planReleaseDateEnd: Int64?

    public var planReleaseDateStart: Int64?

    public var planReleaseReason: Int32?

    public var realName: String?

    public var reportType: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.cashBalanceMax != nil {
            map["CashBalanceMax"] = self.cashBalanceMax!
        }
        if self.cashBalanceMin != nil {
            map["CashBalanceMin"] = self.cashBalanceMin!
        }
        if self.customerAccount != nil {
            map["CustomerAccount"] = self.customerAccount!
        }
        if self.customerClassification != nil {
            map["CustomerClassification"] = self.customerClassification!
        }
        if self.customerPk != nil {
            map["CustomerPk"] = self.customerPk!
        }
        if self.customerRebateType != nil {
            map["CustomerRebateType"] = self.customerRebateType!
        }
        if self.globalConsumptionTag != nil {
            map["GlobalConsumptionTag"] = self.globalConsumptionTag!
        }
        if self.isNewCustomer != nil {
            map["IsNewCustomer"] = self.isNewCustomer!
        }
        if self.maasConsumptionTag != nil {
            map["MaasConsumptionTag"] = self.maasConsumptionTag!
        }
        if self.maasLibraryType != nil {
            map["MaasLibraryType"] = self.maasLibraryType!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.paymentNotificationStatus != nil {
            map["PaymentNotificationStatus"] = self.paymentNotificationStatus!
        }
        if self.pendingInvoiceAmountMax != nil {
            map["PendingInvoiceAmountMax"] = self.pendingInvoiceAmountMax!
        }
        if self.pendingInvoiceAmountMin != nil {
            map["PendingInvoiceAmountMin"] = self.pendingInvoiceAmountMin!
        }
        if self.planReleaseDateEnd != nil {
            map["PlanReleaseDateEnd"] = self.planReleaseDateEnd!
        }
        if self.planReleaseDateStart != nil {
            map["PlanReleaseDateStart"] = self.planReleaseDateStart!
        }
        if self.planReleaseReason != nil {
            map["PlanReleaseReason"] = self.planReleaseReason!
        }
        if self.realName != nil {
            map["RealName"] = self.realName!
        }
        if self.reportType != nil {
            map["ReportType"] = self.reportType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CashBalanceMax"] as? Double {
            self.cashBalanceMax = value
        }
        if let value = dict["CashBalanceMin"] as? Double {
            self.cashBalanceMin = value
        }
        if let value = dict["CustomerAccount"] as? String {
            self.customerAccount = value
        }
        if let value = dict["CustomerClassification"] as? String {
            self.customerClassification = value
        }
        if let value = dict["CustomerPk"] as? Int64 {
            self.customerPk = value
        }
        if let value = dict["CustomerRebateType"] as? Int32 {
            self.customerRebateType = value
        }
        if let value = dict["GlobalConsumptionTag"] as? [String] {
            self.globalConsumptionTag = value
        }
        if let value = dict["IsNewCustomer"] as? Int32 {
            self.isNewCustomer = value
        }
        if let value = dict["MaasConsumptionTag"] as? [String] {
            self.maasConsumptionTag = value
        }
        if let value = dict["MaasLibraryType"] as? Int32 {
            self.maasLibraryType = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PaymentNotificationStatus"] as? Int32 {
            self.paymentNotificationStatus = value
        }
        if let value = dict["PendingInvoiceAmountMax"] as? Double {
            self.pendingInvoiceAmountMax = value
        }
        if let value = dict["PendingInvoiceAmountMin"] as? Double {
            self.pendingInvoiceAmountMin = value
        }
        if let value = dict["PlanReleaseDateEnd"] as? Int64 {
            self.planReleaseDateEnd = value
        }
        if let value = dict["PlanReleaseDateStart"] as? Int64 {
            self.planReleaseDateStart = value
        }
        if let value = dict["PlanReleaseReason"] as? Int32 {
            self.planReleaseReason = value
        }
        if let value = dict["RealName"] as? String {
            self.realName = value
        }
        if let value = dict["ReportType"] as? Int32 {
            self.reportType = value
        }
    }
}

public class GetCustomerListShrinkRequest : Tea.TeaModel {
    public var businessRelationType: Int32?

    public var cashBalanceMax: Double?

    public var cashBalanceMin: Double?

    public var customerAccount: String?

    public var customerClassification: String?

    public var customerPk: Int64?

    public var customerRebateType: Int32?

    public var globalConsumptionTagShrink: String?

    public var isNewCustomer: Int32?

    public var maasConsumptionTagShrink: String?

    public var maasLibraryType: Int32?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var paymentNotificationStatus: Int32?

    public var pendingInvoiceAmountMax: Double?

    public var pendingInvoiceAmountMin: Double?

    public var planReleaseDateEnd: Int64?

    public var planReleaseDateStart: Int64?

    public var planReleaseReason: Int32?

    public var realName: String?

    public var reportType: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.cashBalanceMax != nil {
            map["CashBalanceMax"] = self.cashBalanceMax!
        }
        if self.cashBalanceMin != nil {
            map["CashBalanceMin"] = self.cashBalanceMin!
        }
        if self.customerAccount != nil {
            map["CustomerAccount"] = self.customerAccount!
        }
        if self.customerClassification != nil {
            map["CustomerClassification"] = self.customerClassification!
        }
        if self.customerPk != nil {
            map["CustomerPk"] = self.customerPk!
        }
        if self.customerRebateType != nil {
            map["CustomerRebateType"] = self.customerRebateType!
        }
        if self.globalConsumptionTagShrink != nil {
            map["GlobalConsumptionTag"] = self.globalConsumptionTagShrink!
        }
        if self.isNewCustomer != nil {
            map["IsNewCustomer"] = self.isNewCustomer!
        }
        if self.maasConsumptionTagShrink != nil {
            map["MaasConsumptionTag"] = self.maasConsumptionTagShrink!
        }
        if self.maasLibraryType != nil {
            map["MaasLibraryType"] = self.maasLibraryType!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.paymentNotificationStatus != nil {
            map["PaymentNotificationStatus"] = self.paymentNotificationStatus!
        }
        if self.pendingInvoiceAmountMax != nil {
            map["PendingInvoiceAmountMax"] = self.pendingInvoiceAmountMax!
        }
        if self.pendingInvoiceAmountMin != nil {
            map["PendingInvoiceAmountMin"] = self.pendingInvoiceAmountMin!
        }
        if self.planReleaseDateEnd != nil {
            map["PlanReleaseDateEnd"] = self.planReleaseDateEnd!
        }
        if self.planReleaseDateStart != nil {
            map["PlanReleaseDateStart"] = self.planReleaseDateStart!
        }
        if self.planReleaseReason != nil {
            map["PlanReleaseReason"] = self.planReleaseReason!
        }
        if self.realName != nil {
            map["RealName"] = self.realName!
        }
        if self.reportType != nil {
            map["ReportType"] = self.reportType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CashBalanceMax"] as? Double {
            self.cashBalanceMax = value
        }
        if let value = dict["CashBalanceMin"] as? Double {
            self.cashBalanceMin = value
        }
        if let value = dict["CustomerAccount"] as? String {
            self.customerAccount = value
        }
        if let value = dict["CustomerClassification"] as? String {
            self.customerClassification = value
        }
        if let value = dict["CustomerPk"] as? Int64 {
            self.customerPk = value
        }
        if let value = dict["CustomerRebateType"] as? Int32 {
            self.customerRebateType = value
        }
        if let value = dict["GlobalConsumptionTag"] as? String {
            self.globalConsumptionTagShrink = value
        }
        if let value = dict["IsNewCustomer"] as? Int32 {
            self.isNewCustomer = value
        }
        if let value = dict["MaasConsumptionTag"] as? String {
            self.maasConsumptionTagShrink = value
        }
        if let value = dict["MaasLibraryType"] as? Int32 {
            self.maasLibraryType = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PaymentNotificationStatus"] as? Int32 {
            self.paymentNotificationStatus = value
        }
        if let value = dict["PendingInvoiceAmountMax"] as? Double {
            self.pendingInvoiceAmountMax = value
        }
        if let value = dict["PendingInvoiceAmountMin"] as? Double {
            self.pendingInvoiceAmountMin = value
        }
        if let value = dict["PlanReleaseDateEnd"] as? Int64 {
            self.planReleaseDateEnd = value
        }
        if let value = dict["PlanReleaseDateStart"] as? Int64 {
            self.planReleaseDateStart = value
        }
        if let value = dict["PlanReleaseReason"] as? Int32 {
            self.planReleaseReason = value
        }
        if let value = dict["RealName"] as? String {
            self.realName = value
        }
        if let value = dict["ReportType"] as? Int32 {
            self.reportType = value
        }
    }
}

public class GetCustomerListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class List : Tea.TeaModel {
            public var associationTime: Int64?

            public var businessRelationType: Int32?

            public var cashBalance: String?

            public var currentMonthConsumptionAmount: String?

            public var customerAccount: String?

            public var customerClassification: String?

            public var customerPk: Int64?

            public var customerRebateType: Int32?

            public var followUpAccountNames: String?

            public var globalConsumptionTag: String?

            public var isNewCustomer: Int32?

            public var maasConsumptionTag: String?

            public var maasLibraryType: Int32?

            public var paymentNotificationStatus: Int32?

            public var pendingInvoiceAmount: String?

            public var planReleaseDate: Int64?

            public var planReleaseReason: Int32?

            public var previousMonthConsumptionAmount: String?

            public var realName: String?

            public var reportType: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.associationTime != nil {
                    map["AssociationTime"] = self.associationTime!
                }
                if self.businessRelationType != nil {
                    map["BusinessRelationType"] = self.businessRelationType!
                }
                if self.cashBalance != nil {
                    map["CashBalance"] = self.cashBalance!
                }
                if self.currentMonthConsumptionAmount != nil {
                    map["CurrentMonthConsumptionAmount"] = self.currentMonthConsumptionAmount!
                }
                if self.customerAccount != nil {
                    map["CustomerAccount"] = self.customerAccount!
                }
                if self.customerClassification != nil {
                    map["CustomerClassification"] = self.customerClassification!
                }
                if self.customerPk != nil {
                    map["CustomerPk"] = self.customerPk!
                }
                if self.customerRebateType != nil {
                    map["CustomerRebateType"] = self.customerRebateType!
                }
                if self.followUpAccountNames != nil {
                    map["FollowUpAccountNames"] = self.followUpAccountNames!
                }
                if self.globalConsumptionTag != nil {
                    map["GlobalConsumptionTag"] = self.globalConsumptionTag!
                }
                if self.isNewCustomer != nil {
                    map["IsNewCustomer"] = self.isNewCustomer!
                }
                if self.maasConsumptionTag != nil {
                    map["MaasConsumptionTag"] = self.maasConsumptionTag!
                }
                if self.maasLibraryType != nil {
                    map["MaasLibraryType"] = self.maasLibraryType!
                }
                if self.paymentNotificationStatus != nil {
                    map["PaymentNotificationStatus"] = self.paymentNotificationStatus!
                }
                if self.pendingInvoiceAmount != nil {
                    map["PendingInvoiceAmount"] = self.pendingInvoiceAmount!
                }
                if self.planReleaseDate != nil {
                    map["PlanReleaseDate"] = self.planReleaseDate!
                }
                if self.planReleaseReason != nil {
                    map["PlanReleaseReason"] = self.planReleaseReason!
                }
                if self.previousMonthConsumptionAmount != nil {
                    map["PreviousMonthConsumptionAmount"] = self.previousMonthConsumptionAmount!
                }
                if self.realName != nil {
                    map["RealName"] = self.realName!
                }
                if self.reportType != nil {
                    map["ReportType"] = self.reportType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AssociationTime"] as? Int64 {
                    self.associationTime = value
                }
                if let value = dict["BusinessRelationType"] as? Int32 {
                    self.businessRelationType = value
                }
                if let value = dict["CashBalance"] as? String {
                    self.cashBalance = value
                }
                if let value = dict["CurrentMonthConsumptionAmount"] as? String {
                    self.currentMonthConsumptionAmount = value
                }
                if let value = dict["CustomerAccount"] as? String {
                    self.customerAccount = value
                }
                if let value = dict["CustomerClassification"] as? String {
                    self.customerClassification = value
                }
                if let value = dict["CustomerPk"] as? Int64 {
                    self.customerPk = value
                }
                if let value = dict["CustomerRebateType"] as? Int32 {
                    self.customerRebateType = value
                }
                if let value = dict["FollowUpAccountNames"] as? String {
                    self.followUpAccountNames = value
                }
                if let value = dict["GlobalConsumptionTag"] as? String {
                    self.globalConsumptionTag = value
                }
                if let value = dict["IsNewCustomer"] as? Int32 {
                    self.isNewCustomer = value
                }
                if let value = dict["MaasConsumptionTag"] as? String {
                    self.maasConsumptionTag = value
                }
                if let value = dict["MaasLibraryType"] as? Int32 {
                    self.maasLibraryType = value
                }
                if let value = dict["PaymentNotificationStatus"] as? Int32 {
                    self.paymentNotificationStatus = value
                }
                if let value = dict["PendingInvoiceAmount"] as? String {
                    self.pendingInvoiceAmount = value
                }
                if let value = dict["PlanReleaseDate"] as? Int64 {
                    self.planReleaseDate = value
                }
                if let value = dict["PlanReleaseReason"] as? Int32 {
                    self.planReleaseReason = value
                }
                if let value = dict["PreviousMonthConsumptionAmount"] as? String {
                    self.previousMonthConsumptionAmount = value
                }
                if let value = dict["RealName"] as? String {
                    self.realName = value
                }
                if let value = dict["ReportType"] as? Int32 {
                    self.reportType = value
                }
            }
        }
        public var list: [GetCustomerListResponseBody.Data.List]?

        public var pageNum: Int32?

        public var pageSize: Int32?

        public var total: Int64?

        public var totalPages: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.list != nil {
                var tmp : [Any] = []
                for k in self.list! {
                    tmp.append(k.toMap())
                }
                map["List"] = tmp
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
            if self.totalPages != nil {
                map["TotalPages"] = self.totalPages!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["List"] as? [Any?] {
                var tmp : [GetCustomerListResponseBody.Data.List] = []
                for v in value {
                    if v != nil {
                        var model = GetCustomerListResponseBody.Data.List()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.list = tmp
            }
            if let value = dict["PageNum"] as? Int32 {
                self.pageNum = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
            if let value = dict["TotalPages"] as? Int32 {
                self.totalPages = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: GetCustomerListResponseBody.Data?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetCustomerListResponseBody.Data()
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

public class GetCustomerListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCustomerListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCustomerListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCustomerOrderListRequest : Tea.TeaModel {
    public var customerAccount: String?

    public var customerUid: Int64?

    public var orderCreateAfter: Int64?

    public var orderCreateBefore: Int64?

    public var orderId: Int64?

    public var orderPayAfter: Int64?

    public var orderPayBefore: Int64?

    public var orderStatus: Int32?

    public var orderTypeList: [String]?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var payAmountAfter: Double?

    public var payAmountBefore: Double?

    public var payType: Int32?

    public var productCode: String?

    public var productName: String?

    public var projectId: Int64?

    public var ramAccountForCustomerManager: String?

    public var rebateType: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerAccount != nil {
            map["CustomerAccount"] = self.customerAccount!
        }
        if self.customerUid != nil {
            map["CustomerUid"] = self.customerUid!
        }
        if self.orderCreateAfter != nil {
            map["OrderCreateAfter"] = self.orderCreateAfter!
        }
        if self.orderCreateBefore != nil {
            map["OrderCreateBefore"] = self.orderCreateBefore!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.orderPayAfter != nil {
            map["OrderPayAfter"] = self.orderPayAfter!
        }
        if self.orderPayBefore != nil {
            map["OrderPayBefore"] = self.orderPayBefore!
        }
        if self.orderStatus != nil {
            map["OrderStatus"] = self.orderStatus!
        }
        if self.orderTypeList != nil {
            map["OrderTypeList"] = self.orderTypeList!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.payAmountAfter != nil {
            map["PayAmountAfter"] = self.payAmountAfter!
        }
        if self.payAmountBefore != nil {
            map["PayAmountBefore"] = self.payAmountBefore!
        }
        if self.payType != nil {
            map["PayType"] = self.payType!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.productName != nil {
            map["ProductName"] = self.productName!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.ramAccountForCustomerManager != nil {
            map["RamAccountForCustomerManager"] = self.ramAccountForCustomerManager!
        }
        if self.rebateType != nil {
            map["RebateType"] = self.rebateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerAccount"] as? String {
            self.customerAccount = value
        }
        if let value = dict["CustomerUid"] as? Int64 {
            self.customerUid = value
        }
        if let value = dict["OrderCreateAfter"] as? Int64 {
            self.orderCreateAfter = value
        }
        if let value = dict["OrderCreateBefore"] as? Int64 {
            self.orderCreateBefore = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["OrderPayAfter"] as? Int64 {
            self.orderPayAfter = value
        }
        if let value = dict["OrderPayBefore"] as? Int64 {
            self.orderPayBefore = value
        }
        if let value = dict["OrderStatus"] as? Int32 {
            self.orderStatus = value
        }
        if let value = dict["OrderTypeList"] as? [String] {
            self.orderTypeList = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PayAmountAfter"] as? Double {
            self.payAmountAfter = value
        }
        if let value = dict["PayAmountBefore"] as? Double {
            self.payAmountBefore = value
        }
        if let value = dict["PayType"] as? Int32 {
            self.payType = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["ProductName"] as? String {
            self.productName = value
        }
        if let value = dict["ProjectId"] as? Int64 {
            self.projectId = value
        }
        if let value = dict["RamAccountForCustomerManager"] as? String {
            self.ramAccountForCustomerManager = value
        }
        if let value = dict["RebateType"] as? Int32 {
            self.rebateType = value
        }
    }
}

public class GetCustomerOrderListShrinkRequest : Tea.TeaModel {
    public var customerAccount: String?

    public var customerUid: Int64?

    public var orderCreateAfter: Int64?

    public var orderCreateBefore: Int64?

    public var orderId: Int64?

    public var orderPayAfter: Int64?

    public var orderPayBefore: Int64?

    public var orderStatus: Int32?

    public var orderTypeListShrink: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var payAmountAfter: Double?

    public var payAmountBefore: Double?

    public var payType: Int32?

    public var productCode: String?

    public var productName: String?

    public var projectId: Int64?

    public var ramAccountForCustomerManager: String?

    public var rebateType: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.customerAccount != nil {
            map["CustomerAccount"] = self.customerAccount!
        }
        if self.customerUid != nil {
            map["CustomerUid"] = self.customerUid!
        }
        if self.orderCreateAfter != nil {
            map["OrderCreateAfter"] = self.orderCreateAfter!
        }
        if self.orderCreateBefore != nil {
            map["OrderCreateBefore"] = self.orderCreateBefore!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.orderPayAfter != nil {
            map["OrderPayAfter"] = self.orderPayAfter!
        }
        if self.orderPayBefore != nil {
            map["OrderPayBefore"] = self.orderPayBefore!
        }
        if self.orderStatus != nil {
            map["OrderStatus"] = self.orderStatus!
        }
        if self.orderTypeListShrink != nil {
            map["OrderTypeList"] = self.orderTypeListShrink!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.payAmountAfter != nil {
            map["PayAmountAfter"] = self.payAmountAfter!
        }
        if self.payAmountBefore != nil {
            map["PayAmountBefore"] = self.payAmountBefore!
        }
        if self.payType != nil {
            map["PayType"] = self.payType!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.productName != nil {
            map["ProductName"] = self.productName!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.ramAccountForCustomerManager != nil {
            map["RamAccountForCustomerManager"] = self.ramAccountForCustomerManager!
        }
        if self.rebateType != nil {
            map["RebateType"] = self.rebateType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CustomerAccount"] as? String {
            self.customerAccount = value
        }
        if let value = dict["CustomerUid"] as? Int64 {
            self.customerUid = value
        }
        if let value = dict["OrderCreateAfter"] as? Int64 {
            self.orderCreateAfter = value
        }
        if let value = dict["OrderCreateBefore"] as? Int64 {
            self.orderCreateBefore = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["OrderPayAfter"] as? Int64 {
            self.orderPayAfter = value
        }
        if let value = dict["OrderPayBefore"] as? Int64 {
            self.orderPayBefore = value
        }
        if let value = dict["OrderStatus"] as? Int32 {
            self.orderStatus = value
        }
        if let value = dict["OrderTypeList"] as? String {
            self.orderTypeListShrink = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PayAmountAfter"] as? Double {
            self.payAmountAfter = value
        }
        if let value = dict["PayAmountBefore"] as? Double {
            self.payAmountBefore = value
        }
        if let value = dict["PayType"] as? Int32 {
            self.payType = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["ProductName"] as? String {
            self.productName = value
        }
        if let value = dict["ProjectId"] as? Int64 {
            self.projectId = value
        }
        if let value = dict["RamAccountForCustomerManager"] as? String {
            self.ramAccountForCustomerManager = value
        }
        if let value = dict["RebateType"] as? Int32 {
            self.rebateType = value
        }
    }
}

public class GetCustomerOrderListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var amountDiscount: Double?

        public var amountDue: Double?

        public var createdAt: String?

        public var customerAccount: String?

        public var customerClassification: String?

        public var customerUid: Int64?

        public var deductedAmountByCoupons: Double?

        public var discountedPrice: Double?

        public var orderId: Int64?

        public var orderStatus: Int32?

        public var orderType: String?

        public var paidAt: String?

        public var payType: Int32?

        public var price: Double?

        public var productCode: String?

        public var productName: String?

        public var projectId: Int64?

        public var ramAccountForCustomerManagers: [String]?

        public var rebateType: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.amountDiscount != nil {
                map["AmountDiscount"] = self.amountDiscount!
            }
            if self.amountDue != nil {
                map["AmountDue"] = self.amountDue!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.customerAccount != nil {
                map["CustomerAccount"] = self.customerAccount!
            }
            if self.customerClassification != nil {
                map["CustomerClassification"] = self.customerClassification!
            }
            if self.customerUid != nil {
                map["CustomerUid"] = self.customerUid!
            }
            if self.deductedAmountByCoupons != nil {
                map["DeductedAmountByCoupons"] = self.deductedAmountByCoupons!
            }
            if self.discountedPrice != nil {
                map["DiscountedPrice"] = self.discountedPrice!
            }
            if self.orderId != nil {
                map["OrderId"] = self.orderId!
            }
            if self.orderStatus != nil {
                map["OrderStatus"] = self.orderStatus!
            }
            if self.orderType != nil {
                map["OrderType"] = self.orderType!
            }
            if self.paidAt != nil {
                map["PaidAt"] = self.paidAt!
            }
            if self.payType != nil {
                map["PayType"] = self.payType!
            }
            if self.price != nil {
                map["Price"] = self.price!
            }
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.productName != nil {
                map["ProductName"] = self.productName!
            }
            if self.projectId != nil {
                map["ProjectId"] = self.projectId!
            }
            if self.ramAccountForCustomerManagers != nil {
                map["RamAccountForCustomerManagers"] = self.ramAccountForCustomerManagers!
            }
            if self.rebateType != nil {
                map["RebateType"] = self.rebateType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AmountDiscount"] as? Double {
                self.amountDiscount = value
            }
            if let value = dict["AmountDue"] as? Double {
                self.amountDue = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["CustomerAccount"] as? String {
                self.customerAccount = value
            }
            if let value = dict["CustomerClassification"] as? String {
                self.customerClassification = value
            }
            if let value = dict["CustomerUid"] as? Int64 {
                self.customerUid = value
            }
            if let value = dict["DeductedAmountByCoupons"] as? Double {
                self.deductedAmountByCoupons = value
            }
            if let value = dict["DiscountedPrice"] as? Double {
                self.discountedPrice = value
            }
            if let value = dict["OrderId"] as? Int64 {
                self.orderId = value
            }
            if let value = dict["OrderStatus"] as? Int32 {
                self.orderStatus = value
            }
            if let value = dict["OrderType"] as? String {
                self.orderType = value
            }
            if let value = dict["PaidAt"] as? String {
                self.paidAt = value
            }
            if let value = dict["PayType"] as? Int32 {
                self.payType = value
            }
            if let value = dict["Price"] as? Double {
                self.price = value
            }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["ProductName"] as? String {
                self.productName = value
            }
            if let value = dict["ProjectId"] as? Int64 {
                self.projectId = value
            }
            if let value = dict["RamAccountForCustomerManagers"] as? [String] {
                self.ramAccountForCustomerManagers = value
            }
            if let value = dict["RebateType"] as? Int32 {
                self.rebateType = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: [GetCustomerOrderListResponseBody.Data]?

    public var httpStatusCode: Int32?

    public var message: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [GetCustomerOrderListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetCustomerOrderListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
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
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class GetCustomerOrderListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCustomerOrderListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCustomerOrderListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetCustomerReportListRequest : Tea.TeaModel {
    public var applyType: Int32?

    public var businessRelationType: Int32?

    public var customerAccount: String?

    public var customerPk: Int64?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var reportInvalidTimeEnd: Int64?

    public var reportInvalidTimeStart: Int64?

    public var reportName: String?

    public var reportStatus: Int32?

    public var reportTimeEnd: Int64?

    public var reportTimeStart: Int64?

    public var sceneType: Int32?

    public var submittedByAccount: String?

    public var submittedByName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.applyType != nil {
            map["ApplyType"] = self.applyType!
        }
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.customerAccount != nil {
            map["CustomerAccount"] = self.customerAccount!
        }
        if self.customerPk != nil {
            map["CustomerPk"] = self.customerPk!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.reportInvalidTimeEnd != nil {
            map["ReportInvalidTimeEnd"] = self.reportInvalidTimeEnd!
        }
        if self.reportInvalidTimeStart != nil {
            map["ReportInvalidTimeStart"] = self.reportInvalidTimeStart!
        }
        if self.reportName != nil {
            map["ReportName"] = self.reportName!
        }
        if self.reportStatus != nil {
            map["ReportStatus"] = self.reportStatus!
        }
        if self.reportTimeEnd != nil {
            map["ReportTimeEnd"] = self.reportTimeEnd!
        }
        if self.reportTimeStart != nil {
            map["ReportTimeStart"] = self.reportTimeStart!
        }
        if self.sceneType != nil {
            map["SceneType"] = self.sceneType!
        }
        if self.submittedByAccount != nil {
            map["SubmittedByAccount"] = self.submittedByAccount!
        }
        if self.submittedByName != nil {
            map["SubmittedByName"] = self.submittedByName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ApplyType"] as? Int32 {
            self.applyType = value
        }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CustomerAccount"] as? String {
            self.customerAccount = value
        }
        if let value = dict["CustomerPk"] as? Int64 {
            self.customerPk = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ReportInvalidTimeEnd"] as? Int64 {
            self.reportInvalidTimeEnd = value
        }
        if let value = dict["ReportInvalidTimeStart"] as? Int64 {
            self.reportInvalidTimeStart = value
        }
        if let value = dict["ReportName"] as? String {
            self.reportName = value
        }
        if let value = dict["ReportStatus"] as? Int32 {
            self.reportStatus = value
        }
        if let value = dict["ReportTimeEnd"] as? Int64 {
            self.reportTimeEnd = value
        }
        if let value = dict["ReportTimeStart"] as? Int64 {
            self.reportTimeStart = value
        }
        if let value = dict["SceneType"] as? Int32 {
            self.sceneType = value
        }
        if let value = dict["SubmittedByAccount"] as? String {
            self.submittedByAccount = value
        }
        if let value = dict["SubmittedByName"] as? String {
            self.submittedByName = value
        }
    }
}

public class GetCustomerReportListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class List : Tea.TeaModel {
            public var applyType: Int32?

            public var associationTime: Int64?

            public var businessRelationType: Int32?

            public var customerAccount: String?

            public var customerPk: Int64?

            public var phone: String?

            public var realName: String?

            public var recordId: Int64?

            public var registrationTime: Int64?

            public var reportInvalidTime: Int64?

            public var reportName: String?

            public var reportStatus: Int32?

            public var reportTime: Int64?

            public var sceneType: Int32?

            public var submittedByAccount: String?

            public var submittedByName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.applyType != nil {
                    map["ApplyType"] = self.applyType!
                }
                if self.associationTime != nil {
                    map["AssociationTime"] = self.associationTime!
                }
                if self.businessRelationType != nil {
                    map["BusinessRelationType"] = self.businessRelationType!
                }
                if self.customerAccount != nil {
                    map["CustomerAccount"] = self.customerAccount!
                }
                if self.customerPk != nil {
                    map["CustomerPk"] = self.customerPk!
                }
                if self.phone != nil {
                    map["Phone"] = self.phone!
                }
                if self.realName != nil {
                    map["RealName"] = self.realName!
                }
                if self.recordId != nil {
                    map["RecordId"] = self.recordId!
                }
                if self.registrationTime != nil {
                    map["RegistrationTime"] = self.registrationTime!
                }
                if self.reportInvalidTime != nil {
                    map["ReportInvalidTime"] = self.reportInvalidTime!
                }
                if self.reportName != nil {
                    map["ReportName"] = self.reportName!
                }
                if self.reportStatus != nil {
                    map["ReportStatus"] = self.reportStatus!
                }
                if self.reportTime != nil {
                    map["ReportTime"] = self.reportTime!
                }
                if self.sceneType != nil {
                    map["SceneType"] = self.sceneType!
                }
                if self.submittedByAccount != nil {
                    map["SubmittedByAccount"] = self.submittedByAccount!
                }
                if self.submittedByName != nil {
                    map["SubmittedByName"] = self.submittedByName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ApplyType"] as? Int32 {
                    self.applyType = value
                }
                if let value = dict["AssociationTime"] as? Int64 {
                    self.associationTime = value
                }
                if let value = dict["BusinessRelationType"] as? Int32 {
                    self.businessRelationType = value
                }
                if let value = dict["CustomerAccount"] as? String {
                    self.customerAccount = value
                }
                if let value = dict["CustomerPk"] as? Int64 {
                    self.customerPk = value
                }
                if let value = dict["Phone"] as? String {
                    self.phone = value
                }
                if let value = dict["RealName"] as? String {
                    self.realName = value
                }
                if let value = dict["RecordId"] as? Int64 {
                    self.recordId = value
                }
                if let value = dict["RegistrationTime"] as? Int64 {
                    self.registrationTime = value
                }
                if let value = dict["ReportInvalidTime"] as? Int64 {
                    self.reportInvalidTime = value
                }
                if let value = dict["ReportName"] as? String {
                    self.reportName = value
                }
                if let value = dict["ReportStatus"] as? Int32 {
                    self.reportStatus = value
                }
                if let value = dict["ReportTime"] as? Int64 {
                    self.reportTime = value
                }
                if let value = dict["SceneType"] as? Int32 {
                    self.sceneType = value
                }
                if let value = dict["SubmittedByAccount"] as? String {
                    self.submittedByAccount = value
                }
                if let value = dict["SubmittedByName"] as? String {
                    self.submittedByName = value
                }
            }
        }
        public var list: [GetCustomerReportListResponseBody.Data.List]?

        public var pageNum: Int32?

        public var pageSize: Int32?

        public var total: Int64?

        public var totalPages: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.list != nil {
                var tmp : [Any] = []
                for k in self.list! {
                    tmp.append(k.toMap())
                }
                map["List"] = tmp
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
            if self.totalPages != nil {
                map["TotalPages"] = self.totalPages!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["List"] as? [Any?] {
                var tmp : [GetCustomerReportListResponseBody.Data.List] = []
                for v in value {
                    if v != nil {
                        var model = GetCustomerReportListResponseBody.Data.List()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.list = tmp
            }
            if let value = dict["PageNum"] as? Int32 {
                self.pageNum = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
            if let value = dict["TotalPages"] as? Int32 {
                self.totalPages = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: GetCustomerReportListResponseBody.Data?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetCustomerReportListResponseBody.Data()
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

public class GetCustomerReportListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetCustomerReportListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetCustomerReportListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetIntlCommissionDetailFileListRequest : Tea.TeaModel {
    public var billMonth: String?

    public var ossAccessKeyId: String?

    public var ossAccessKeySecret: String?

    public var ossBucketName: String?

    public var ossEndpoint: String?

    public var ossRegion: String?

    public var ossSecurityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.billMonth != nil {
            map["BillMonth"] = self.billMonth!
        }
        if self.ossAccessKeyId != nil {
            map["OssAccessKeyId"] = self.ossAccessKeyId!
        }
        if self.ossAccessKeySecret != nil {
            map["OssAccessKeySecret"] = self.ossAccessKeySecret!
        }
        if self.ossBucketName != nil {
            map["OssBucketName"] = self.ossBucketName!
        }
        if self.ossEndpoint != nil {
            map["OssEndpoint"] = self.ossEndpoint!
        }
        if self.ossRegion != nil {
            map["OssRegion"] = self.ossRegion!
        }
        if self.ossSecurityToken != nil {
            map["OssSecurityToken"] = self.ossSecurityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BillMonth"] as? String {
            self.billMonth = value
        }
        if let value = dict["OssAccessKeyId"] as? String {
            self.ossAccessKeyId = value
        }
        if let value = dict["OssAccessKeySecret"] as? String {
            self.ossAccessKeySecret = value
        }
        if let value = dict["OssBucketName"] as? String {
            self.ossBucketName = value
        }
        if let value = dict["OssEndpoint"] as? String {
            self.ossEndpoint = value
        }
        if let value = dict["OssRegion"] as? String {
            self.ossRegion = value
        }
        if let value = dict["OssSecurityToken"] as? String {
            self.ossSecurityToken = value
        }
    }
}

public class GetIntlCommissionDetailFileListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class FileList : Tea.TeaModel {
            public var bucketSyncStatus: String?

            public var commissionPolicyName: String?

            public var fileName: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bucketSyncStatus != nil {
                    map["BucketSyncStatus"] = self.bucketSyncStatus!
                }
                if self.commissionPolicyName != nil {
                    map["CommissionPolicyName"] = self.commissionPolicyName!
                }
                if self.fileName != nil {
                    map["FileName"] = self.fileName!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BucketSyncStatus"] as? String {
                    self.bucketSyncStatus = value
                }
                if let value = dict["CommissionPolicyName"] as? String {
                    self.commissionPolicyName = value
                }
                if let value = dict["FileName"] as? String {
                    self.fileName = value
                }
            }
        }
        public var billMonth: String?

        public var fileList: [GetIntlCommissionDetailFileListResponseBody.Data.FileList]?

        public var partnerUid: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.billMonth != nil {
                map["BillMonth"] = self.billMonth!
            }
            if self.fileList != nil {
                var tmp : [Any] = []
                for k in self.fileList! {
                    tmp.append(k.toMap())
                }
                map["FileList"] = tmp
            }
            if self.partnerUid != nil {
                map["PartnerUid"] = self.partnerUid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BillMonth"] as? String {
                self.billMonth = value
            }
            if let value = dict["FileList"] as? [Any?] {
                var tmp : [GetIntlCommissionDetailFileListResponseBody.Data.FileList] = []
                for v in value {
                    if v != nil {
                        var model = GetIntlCommissionDetailFileListResponseBody.Data.FileList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.fileList = tmp
            }
            if let value = dict["PartnerUid"] as? String {
                self.partnerUid = value
            }
        }
    }
    public var code: String?

    public var data: GetIntlCommissionDetailFileListResponseBody.Data?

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
            var model = GetIntlCommissionDetailFileListResponseBody.Data()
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

public class GetIntlCommissionDetailFileListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetIntlCommissionDetailFileListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetIntlCommissionDetailFileListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetReleasedCustomerListRequest : Tea.TeaModel {
    public var actualReleaseDateEnd: Int64?

    public var actualReleaseDateStart: Int64?

    public var actualReleaseReason: Int32?

    public var businessRelationType: Int32?

    public var cashBalanceMax: Double?

    public var cashBalanceMin: Double?

    public var customerAccount: String?

    public var customerClassification: String?

    public var customerPk: Int64?

    public var customerRebateType: Int32?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var paymentNotificationStatus: Int32?

    public var pendingInvoiceAmountMax: Double?

    public var pendingInvoiceAmountMin: Double?

    public var realName: String?

    public var reportType: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.actualReleaseDateEnd != nil {
            map["ActualReleaseDateEnd"] = self.actualReleaseDateEnd!
        }
        if self.actualReleaseDateStart != nil {
            map["ActualReleaseDateStart"] = self.actualReleaseDateStart!
        }
        if self.actualReleaseReason != nil {
            map["ActualReleaseReason"] = self.actualReleaseReason!
        }
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.cashBalanceMax != nil {
            map["CashBalanceMax"] = self.cashBalanceMax!
        }
        if self.cashBalanceMin != nil {
            map["CashBalanceMin"] = self.cashBalanceMin!
        }
        if self.customerAccount != nil {
            map["CustomerAccount"] = self.customerAccount!
        }
        if self.customerClassification != nil {
            map["CustomerClassification"] = self.customerClassification!
        }
        if self.customerPk != nil {
            map["CustomerPk"] = self.customerPk!
        }
        if self.customerRebateType != nil {
            map["CustomerRebateType"] = self.customerRebateType!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.paymentNotificationStatus != nil {
            map["PaymentNotificationStatus"] = self.paymentNotificationStatus!
        }
        if self.pendingInvoiceAmountMax != nil {
            map["PendingInvoiceAmountMax"] = self.pendingInvoiceAmountMax!
        }
        if self.pendingInvoiceAmountMin != nil {
            map["PendingInvoiceAmountMin"] = self.pendingInvoiceAmountMin!
        }
        if self.realName != nil {
            map["RealName"] = self.realName!
        }
        if self.reportType != nil {
            map["ReportType"] = self.reportType!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ActualReleaseDateEnd"] as? Int64 {
            self.actualReleaseDateEnd = value
        }
        if let value = dict["ActualReleaseDateStart"] as? Int64 {
            self.actualReleaseDateStart = value
        }
        if let value = dict["ActualReleaseReason"] as? Int32 {
            self.actualReleaseReason = value
        }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CashBalanceMax"] as? Double {
            self.cashBalanceMax = value
        }
        if let value = dict["CashBalanceMin"] as? Double {
            self.cashBalanceMin = value
        }
        if let value = dict["CustomerAccount"] as? String {
            self.customerAccount = value
        }
        if let value = dict["CustomerClassification"] as? String {
            self.customerClassification = value
        }
        if let value = dict["CustomerPk"] as? Int64 {
            self.customerPk = value
        }
        if let value = dict["CustomerRebateType"] as? Int32 {
            self.customerRebateType = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PaymentNotificationStatus"] as? Int32 {
            self.paymentNotificationStatus = value
        }
        if let value = dict["PendingInvoiceAmountMax"] as? Double {
            self.pendingInvoiceAmountMax = value
        }
        if let value = dict["PendingInvoiceAmountMin"] as? Double {
            self.pendingInvoiceAmountMin = value
        }
        if let value = dict["RealName"] as? String {
            self.realName = value
        }
        if let value = dict["ReportType"] as? Int32 {
            self.reportType = value
        }
    }
}

public class GetReleasedCustomerListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class List : Tea.TeaModel {
            public var actualReleaseDate: Int64?

            public var actualReleaseReason: Int32?

            public var associationTime: Int64?

            public var businessRelationType: Int32?

            public var cashBalance: String?

            public var customerAccount: String?

            public var customerClassification: String?

            public var customerPk: Int64?

            public var customerRebateType: Int32?

            public var followUpAccountNames: String?

            public var paymentNotificationStatus: Int32?

            public var pendingInvoiceAmount: String?

            public var realName: String?

            public var reportType: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.actualReleaseDate != nil {
                    map["ActualReleaseDate"] = self.actualReleaseDate!
                }
                if self.actualReleaseReason != nil {
                    map["ActualReleaseReason"] = self.actualReleaseReason!
                }
                if self.associationTime != nil {
                    map["AssociationTime"] = self.associationTime!
                }
                if self.businessRelationType != nil {
                    map["BusinessRelationType"] = self.businessRelationType!
                }
                if self.cashBalance != nil {
                    map["CashBalance"] = self.cashBalance!
                }
                if self.customerAccount != nil {
                    map["CustomerAccount"] = self.customerAccount!
                }
                if self.customerClassification != nil {
                    map["CustomerClassification"] = self.customerClassification!
                }
                if self.customerPk != nil {
                    map["CustomerPk"] = self.customerPk!
                }
                if self.customerRebateType != nil {
                    map["CustomerRebateType"] = self.customerRebateType!
                }
                if self.followUpAccountNames != nil {
                    map["FollowUpAccountNames"] = self.followUpAccountNames!
                }
                if self.paymentNotificationStatus != nil {
                    map["PaymentNotificationStatus"] = self.paymentNotificationStatus!
                }
                if self.pendingInvoiceAmount != nil {
                    map["PendingInvoiceAmount"] = self.pendingInvoiceAmount!
                }
                if self.realName != nil {
                    map["RealName"] = self.realName!
                }
                if self.reportType != nil {
                    map["ReportType"] = self.reportType!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ActualReleaseDate"] as? Int64 {
                    self.actualReleaseDate = value
                }
                if let value = dict["ActualReleaseReason"] as? Int32 {
                    self.actualReleaseReason = value
                }
                if let value = dict["AssociationTime"] as? Int64 {
                    self.associationTime = value
                }
                if let value = dict["BusinessRelationType"] as? Int32 {
                    self.businessRelationType = value
                }
                if let value = dict["CashBalance"] as? String {
                    self.cashBalance = value
                }
                if let value = dict["CustomerAccount"] as? String {
                    self.customerAccount = value
                }
                if let value = dict["CustomerClassification"] as? String {
                    self.customerClassification = value
                }
                if let value = dict["CustomerPk"] as? Int64 {
                    self.customerPk = value
                }
                if let value = dict["CustomerRebateType"] as? Int32 {
                    self.customerRebateType = value
                }
                if let value = dict["FollowUpAccountNames"] as? String {
                    self.followUpAccountNames = value
                }
                if let value = dict["PaymentNotificationStatus"] as? Int32 {
                    self.paymentNotificationStatus = value
                }
                if let value = dict["PendingInvoiceAmount"] as? String {
                    self.pendingInvoiceAmount = value
                }
                if let value = dict["RealName"] as? String {
                    self.realName = value
                }
                if let value = dict["ReportType"] as? Int32 {
                    self.reportType = value
                }
            }
        }
        public var list: [GetReleasedCustomerListResponseBody.Data.List]?

        public var pageNum: Int32?

        public var pageSize: Int32?

        public var total: Int64?

        public var totalPages: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.list != nil {
                var tmp : [Any] = []
                for k in self.list! {
                    tmp.append(k.toMap())
                }
                map["List"] = tmp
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
            if self.totalPages != nil {
                map["TotalPages"] = self.totalPages!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["List"] as? [Any?] {
                var tmp : [GetReleasedCustomerListResponseBody.Data.List] = []
                for v in value {
                    if v != nil {
                        var model = GetReleasedCustomerListResponseBody.Data.List()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.list = tmp
            }
            if let value = dict["PageNum"] as? Int32 {
                self.pageNum = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
            if let value = dict["TotalPages"] as? Int32 {
                self.totalPages = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: GetReleasedCustomerListResponseBody.Data?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetReleasedCustomerListResponseBody.Data()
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

public class GetReleasedCustomerListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetReleasedCustomerListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetReleasedCustomerListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetRenewalRateListRequest : Tea.TeaModel {
    public var fiscalYearAndQuarter: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.fiscalYearAndQuarter != nil {
            map["FiscalYearAndQuarter"] = self.fiscalYearAndQuarter!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FiscalYearAndQuarter"] as? String {
            self.fiscalYearAndQuarter = value
        }
    }
}

public class GetRenewalRateListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var customerAdjustedRenewalAmountDue: Double?

        public var customerOtherBillAmount: Double?

        public var finalCustomerRenewalAmountDue: Double?

        public var finalCustomerRenewalRate: Double?

        public var finalCustomerRenewedAmount: Double?

        public var finalOtherBillAmount: Double?

        public var finalRenewalAmountDue: Double?

        public var finalRenewalRate: Double?

        public var finalRenewedAmount: Double?

        public var finalSubPartnerRenewalAmountDue: Double?

        public var finalSubPartnerRenewalRate: Double?

        public var finalSubPartnerRenewedAmount: Double?

        public var fiscalYearAndQuarter: String?

        public var masterPid: String?

        public var masterPidName: String?

        public var specialCustomerRenewRatio: Double?

        public var specialCustomerRenewalAmountDue: Double?

        public var specialCustomerRenewedAmount: Double?

        public var specialFinalRenewRatio: Double?

        public var specialFinalRenewalAmountDue: Double?

        public var specialFinalRenewedAmount: Double?

        public var specialSubPartnerRenewRatio: Double?

        public var specialSubPartnerRenewalAmountDue: Double?

        public var specialSubPartnerRenewedAmount: Double?

        public var subPartnerAdjustedRenewalAmountDue: Double?

        public var subPartnerOtherBillAmount: Double?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.customerAdjustedRenewalAmountDue != nil {
                map["CustomerAdjustedRenewalAmountDue"] = self.customerAdjustedRenewalAmountDue!
            }
            if self.customerOtherBillAmount != nil {
                map["CustomerOtherBillAmount"] = self.customerOtherBillAmount!
            }
            if self.finalCustomerRenewalAmountDue != nil {
                map["FinalCustomerRenewalAmountDue"] = self.finalCustomerRenewalAmountDue!
            }
            if self.finalCustomerRenewalRate != nil {
                map["FinalCustomerRenewalRate"] = self.finalCustomerRenewalRate!
            }
            if self.finalCustomerRenewedAmount != nil {
                map["FinalCustomerRenewedAmount"] = self.finalCustomerRenewedAmount!
            }
            if self.finalOtherBillAmount != nil {
                map["FinalOtherBillAmount"] = self.finalOtherBillAmount!
            }
            if self.finalRenewalAmountDue != nil {
                map["FinalRenewalAmountDue"] = self.finalRenewalAmountDue!
            }
            if self.finalRenewalRate != nil {
                map["FinalRenewalRate"] = self.finalRenewalRate!
            }
            if self.finalRenewedAmount != nil {
                map["FinalRenewedAmount"] = self.finalRenewedAmount!
            }
            if self.finalSubPartnerRenewalAmountDue != nil {
                map["FinalSubPartnerRenewalAmountDue"] = self.finalSubPartnerRenewalAmountDue!
            }
            if self.finalSubPartnerRenewalRate != nil {
                map["FinalSubPartnerRenewalRate"] = self.finalSubPartnerRenewalRate!
            }
            if self.finalSubPartnerRenewedAmount != nil {
                map["FinalSubPartnerRenewedAmount"] = self.finalSubPartnerRenewedAmount!
            }
            if self.fiscalYearAndQuarter != nil {
                map["FiscalYearAndQuarter"] = self.fiscalYearAndQuarter!
            }
            if self.masterPid != nil {
                map["MasterPid"] = self.masterPid!
            }
            if self.masterPidName != nil {
                map["MasterPidName"] = self.masterPidName!
            }
            if self.specialCustomerRenewRatio != nil {
                map["SpecialCustomerRenewRatio"] = self.specialCustomerRenewRatio!
            }
            if self.specialCustomerRenewalAmountDue != nil {
                map["SpecialCustomerRenewalAmountDue"] = self.specialCustomerRenewalAmountDue!
            }
            if self.specialCustomerRenewedAmount != nil {
                map["SpecialCustomerRenewedAmount"] = self.specialCustomerRenewedAmount!
            }
            if self.specialFinalRenewRatio != nil {
                map["SpecialFinalRenewRatio"] = self.specialFinalRenewRatio!
            }
            if self.specialFinalRenewalAmountDue != nil {
                map["SpecialFinalRenewalAmountDue"] = self.specialFinalRenewalAmountDue!
            }
            if self.specialFinalRenewedAmount != nil {
                map["SpecialFinalRenewedAmount"] = self.specialFinalRenewedAmount!
            }
            if self.specialSubPartnerRenewRatio != nil {
                map["SpecialSubPartnerRenewRatio"] = self.specialSubPartnerRenewRatio!
            }
            if self.specialSubPartnerRenewalAmountDue != nil {
                map["SpecialSubPartnerRenewalAmountDue"] = self.specialSubPartnerRenewalAmountDue!
            }
            if self.specialSubPartnerRenewedAmount != nil {
                map["SpecialSubPartnerRenewedAmount"] = self.specialSubPartnerRenewedAmount!
            }
            if self.subPartnerAdjustedRenewalAmountDue != nil {
                map["SubPartnerAdjustedRenewalAmountDue"] = self.subPartnerAdjustedRenewalAmountDue!
            }
            if self.subPartnerOtherBillAmount != nil {
                map["SubPartnerOtherBillAmount"] = self.subPartnerOtherBillAmount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CustomerAdjustedRenewalAmountDue"] as? Double {
                self.customerAdjustedRenewalAmountDue = value
            }
            if let value = dict["CustomerOtherBillAmount"] as? Double {
                self.customerOtherBillAmount = value
            }
            if let value = dict["FinalCustomerRenewalAmountDue"] as? Double {
                self.finalCustomerRenewalAmountDue = value
            }
            if let value = dict["FinalCustomerRenewalRate"] as? Double {
                self.finalCustomerRenewalRate = value
            }
            if let value = dict["FinalCustomerRenewedAmount"] as? Double {
                self.finalCustomerRenewedAmount = value
            }
            if let value = dict["FinalOtherBillAmount"] as? Double {
                self.finalOtherBillAmount = value
            }
            if let value = dict["FinalRenewalAmountDue"] as? Double {
                self.finalRenewalAmountDue = value
            }
            if let value = dict["FinalRenewalRate"] as? Double {
                self.finalRenewalRate = value
            }
            if let value = dict["FinalRenewedAmount"] as? Double {
                self.finalRenewedAmount = value
            }
            if let value = dict["FinalSubPartnerRenewalAmountDue"] as? Double {
                self.finalSubPartnerRenewalAmountDue = value
            }
            if let value = dict["FinalSubPartnerRenewalRate"] as? Double {
                self.finalSubPartnerRenewalRate = value
            }
            if let value = dict["FinalSubPartnerRenewedAmount"] as? Double {
                self.finalSubPartnerRenewedAmount = value
            }
            if let value = dict["FiscalYearAndQuarter"] as? String {
                self.fiscalYearAndQuarter = value
            }
            if let value = dict["MasterPid"] as? String {
                self.masterPid = value
            }
            if let value = dict["MasterPidName"] as? String {
                self.masterPidName = value
            }
            if let value = dict["SpecialCustomerRenewRatio"] as? Double {
                self.specialCustomerRenewRatio = value
            }
            if let value = dict["SpecialCustomerRenewalAmountDue"] as? Double {
                self.specialCustomerRenewalAmountDue = value
            }
            if let value = dict["SpecialCustomerRenewedAmount"] as? Double {
                self.specialCustomerRenewedAmount = value
            }
            if let value = dict["SpecialFinalRenewRatio"] as? Double {
                self.specialFinalRenewRatio = value
            }
            if let value = dict["SpecialFinalRenewalAmountDue"] as? Double {
                self.specialFinalRenewalAmountDue = value
            }
            if let value = dict["SpecialFinalRenewedAmount"] as? Double {
                self.specialFinalRenewedAmount = value
            }
            if let value = dict["SpecialSubPartnerRenewRatio"] as? Double {
                self.specialSubPartnerRenewRatio = value
            }
            if let value = dict["SpecialSubPartnerRenewalAmountDue"] as? Double {
                self.specialSubPartnerRenewalAmountDue = value
            }
            if let value = dict["SpecialSubPartnerRenewedAmount"] as? Double {
                self.specialSubPartnerRenewedAmount = value
            }
            if let value = dict["SubPartnerAdjustedRenewalAmountDue"] as? Double {
                self.subPartnerAdjustedRenewalAmountDue = value
            }
            if let value = dict["SubPartnerOtherBillAmount"] as? Double {
                self.subPartnerOtherBillAmount = value
            }
        }
    }
    public var code: String?

    public var data: [GetRenewalRateListResponseBody.Data]?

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
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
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
        if let value = dict["Data"] as? [Any?] {
            var tmp : [GetRenewalRateListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetRenewalRateListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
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

public class GetRenewalRateListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetRenewalRateListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetRenewalRateListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSubPartnerListRequest : Tea.TeaModel {
    public var pageNo: Int32?

    public var pageSize: Int32?

    public var subPartnerCompanyName: String?

    public var subPartnerPid: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.subPartnerCompanyName != nil {
            map["SubPartnerCompanyName"] = self.subPartnerCompanyName!
        }
        if self.subPartnerPid != nil {
            map["SubPartnerPid"] = self.subPartnerPid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SubPartnerCompanyName"] as? String {
            self.subPartnerCompanyName = value
        }
        if let value = dict["SubPartnerPid"] as? String {
            self.subPartnerPid = value
        }
    }
}

public class GetSubPartnerListResponseBody : Tea.TeaModel {
    public class SubPartnerList : Tea.TeaModel {
        public var address: String?

        public var agreementStatus: String?

        public var agreementStatusDesc: String?

        public var city: String?

        public var companyName: String?

        public var contact: String?

        public var district: String?

        public var joinTime: String?

        public var masterAccount: String?

        public var masterUid: String?

        public var pid: String?

        public var province: String?

        public override init() {
            super.init()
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
            if self.agreementStatus != nil {
                map["AgreementStatus"] = self.agreementStatus!
            }
            if self.agreementStatusDesc != nil {
                map["AgreementStatusDesc"] = self.agreementStatusDesc!
            }
            if self.city != nil {
                map["City"] = self.city!
            }
            if self.companyName != nil {
                map["CompanyName"] = self.companyName!
            }
            if self.contact != nil {
                map["Contact"] = self.contact!
            }
            if self.district != nil {
                map["District"] = self.district!
            }
            if self.joinTime != nil {
                map["JoinTime"] = self.joinTime!
            }
            if self.masterAccount != nil {
                map["MasterAccount"] = self.masterAccount!
            }
            if self.masterUid != nil {
                map["MasterUid"] = self.masterUid!
            }
            if self.pid != nil {
                map["Pid"] = self.pid!
            }
            if self.province != nil {
                map["Province"] = self.province!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Address"] as? String {
                self.address = value
            }
            if let value = dict["AgreementStatus"] as? String {
                self.agreementStatus = value
            }
            if let value = dict["AgreementStatusDesc"] as? String {
                self.agreementStatusDesc = value
            }
            if let value = dict["City"] as? String {
                self.city = value
            }
            if let value = dict["CompanyName"] as? String {
                self.companyName = value
            }
            if let value = dict["Contact"] as? String {
                self.contact = value
            }
            if let value = dict["District"] as? String {
                self.district = value
            }
            if let value = dict["JoinTime"] as? String {
                self.joinTime = value
            }
            if let value = dict["MasterAccount"] as? String {
                self.masterAccount = value
            }
            if let value = dict["MasterUid"] as? String {
                self.masterUid = value
            }
            if let value = dict["Pid"] as? String {
                self.pid = value
            }
            if let value = dict["Province"] as? String {
                self.province = value
            }
        }
    }
    public var message: String?

    public var pageNo: String?

    public var pageSize: String?

    public var requestId: String?

    public var subPartnerList: [GetSubPartnerListResponseBody.SubPartnerList]?

    public var success: Bool?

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
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.subPartnerList != nil {
            var tmp : [Any] = []
            for k in self.subPartnerList! {
                tmp.append(k.toMap())
            }
            map["SubPartnerList"] = tmp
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PageNo"] as? String {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? String {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SubPartnerList"] as? [Any?] {
            var tmp : [GetSubPartnerListResponseBody.SubPartnerList] = []
            for v in value {
                if v != nil {
                    var model = GetSubPartnerListResponseBody.SubPartnerList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.subPartnerList = tmp
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class GetSubPartnerListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSubPartnerListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSubPartnerListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetSubPartnerOrderListRequest : Tea.TeaModel {
    public var orderCreateAfter: Int64?

    public var orderCreateBefore: Int64?

    public var orderId: Int64?

    public var orderPayAfter: Int64?

    public var orderPayBefore: Int64?

    public var orderStatus: Int64?

    public var orderTypeList: [String]?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var payAmountAfter: Int64?

    public var payAmountBefore: Int64?

    public var payType: Int64?

    public var productCode: String?

    public var productName: String?

    public var projectId: Int64?

    public var subPartnerName: String?

    public var subPartnerUid: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.orderCreateAfter != nil {
            map["OrderCreateAfter"] = self.orderCreateAfter!
        }
        if self.orderCreateBefore != nil {
            map["OrderCreateBefore"] = self.orderCreateBefore!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.orderPayAfter != nil {
            map["OrderPayAfter"] = self.orderPayAfter!
        }
        if self.orderPayBefore != nil {
            map["OrderPayBefore"] = self.orderPayBefore!
        }
        if self.orderStatus != nil {
            map["OrderStatus"] = self.orderStatus!
        }
        if self.orderTypeList != nil {
            map["OrderTypeList"] = self.orderTypeList!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.payAmountAfter != nil {
            map["PayAmountAfter"] = self.payAmountAfter!
        }
        if self.payAmountBefore != nil {
            map["PayAmountBefore"] = self.payAmountBefore!
        }
        if self.payType != nil {
            map["PayType"] = self.payType!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.productName != nil {
            map["ProductName"] = self.productName!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.subPartnerName != nil {
            map["SubPartnerName"] = self.subPartnerName!
        }
        if self.subPartnerUid != nil {
            map["SubPartnerUid"] = self.subPartnerUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderCreateAfter"] as? Int64 {
            self.orderCreateAfter = value
        }
        if let value = dict["OrderCreateBefore"] as? Int64 {
            self.orderCreateBefore = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["OrderPayAfter"] as? Int64 {
            self.orderPayAfter = value
        }
        if let value = dict["OrderPayBefore"] as? Int64 {
            self.orderPayBefore = value
        }
        if let value = dict["OrderStatus"] as? Int64 {
            self.orderStatus = value
        }
        if let value = dict["OrderTypeList"] as? [String] {
            self.orderTypeList = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PayAmountAfter"] as? Int64 {
            self.payAmountAfter = value
        }
        if let value = dict["PayAmountBefore"] as? Int64 {
            self.payAmountBefore = value
        }
        if let value = dict["PayType"] as? Int64 {
            self.payType = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["ProductName"] as? String {
            self.productName = value
        }
        if let value = dict["ProjectId"] as? Int64 {
            self.projectId = value
        }
        if let value = dict["SubPartnerName"] as? String {
            self.subPartnerName = value
        }
        if let value = dict["SubPartnerUid"] as? Int64 {
            self.subPartnerUid = value
        }
    }
}

public class GetSubPartnerOrderListShrinkRequest : Tea.TeaModel {
    public var orderCreateAfter: Int64?

    public var orderCreateBefore: Int64?

    public var orderId: Int64?

    public var orderPayAfter: Int64?

    public var orderPayBefore: Int64?

    public var orderStatus: Int64?

    public var orderTypeListShrink: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var payAmountAfter: Int64?

    public var payAmountBefore: Int64?

    public var payType: Int64?

    public var productCode: String?

    public var productName: String?

    public var projectId: Int64?

    public var subPartnerName: String?

    public var subPartnerUid: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.orderCreateAfter != nil {
            map["OrderCreateAfter"] = self.orderCreateAfter!
        }
        if self.orderCreateBefore != nil {
            map["OrderCreateBefore"] = self.orderCreateBefore!
        }
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.orderPayAfter != nil {
            map["OrderPayAfter"] = self.orderPayAfter!
        }
        if self.orderPayBefore != nil {
            map["OrderPayBefore"] = self.orderPayBefore!
        }
        if self.orderStatus != nil {
            map["OrderStatus"] = self.orderStatus!
        }
        if self.orderTypeListShrink != nil {
            map["OrderTypeList"] = self.orderTypeListShrink!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.payAmountAfter != nil {
            map["PayAmountAfter"] = self.payAmountAfter!
        }
        if self.payAmountBefore != nil {
            map["PayAmountBefore"] = self.payAmountBefore!
        }
        if self.payType != nil {
            map["PayType"] = self.payType!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.productName != nil {
            map["ProductName"] = self.productName!
        }
        if self.projectId != nil {
            map["ProjectId"] = self.projectId!
        }
        if self.subPartnerName != nil {
            map["SubPartnerName"] = self.subPartnerName!
        }
        if self.subPartnerUid != nil {
            map["SubPartnerUid"] = self.subPartnerUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderCreateAfter"] as? Int64 {
            self.orderCreateAfter = value
        }
        if let value = dict["OrderCreateBefore"] as? Int64 {
            self.orderCreateBefore = value
        }
        if let value = dict["OrderId"] as? Int64 {
            self.orderId = value
        }
        if let value = dict["OrderPayAfter"] as? Int64 {
            self.orderPayAfter = value
        }
        if let value = dict["OrderPayBefore"] as? Int64 {
            self.orderPayBefore = value
        }
        if let value = dict["OrderStatus"] as? Int64 {
            self.orderStatus = value
        }
        if let value = dict["OrderTypeList"] as? String {
            self.orderTypeListShrink = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PayAmountAfter"] as? Int64 {
            self.payAmountAfter = value
        }
        if let value = dict["PayAmountBefore"] as? Int64 {
            self.payAmountBefore = value
        }
        if let value = dict["PayType"] as? Int64 {
            self.payType = value
        }
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["ProductName"] as? String {
            self.productName = value
        }
        if let value = dict["ProjectId"] as? Int64 {
            self.projectId = value
        }
        if let value = dict["SubPartnerName"] as? String {
            self.subPartnerName = value
        }
        if let value = dict["SubPartnerUid"] as? Int64 {
            self.subPartnerUid = value
        }
    }
}

public class GetSubPartnerOrderListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var amountDiscount: Double?

        public var amountDue: Double?

        public var createdAt: String?

        public var customerClassification: String?

        public var deductedAmountByCoupons: Double?

        public var discountedPrice: Double?

        public var orderId: Int64?

        public var orderStatus: Int32?

        public var orderType: String?

        public var paidAt: String?

        public var payType: Int32?

        public var price: Double?

        public var productCode: String?

        public var productName: String?

        public var projectId: Int64?

        public var subPartnerName: String?

        public var subPartnerUid: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.amountDiscount != nil {
                map["AmountDiscount"] = self.amountDiscount!
            }
            if self.amountDue != nil {
                map["AmountDue"] = self.amountDue!
            }
            if self.createdAt != nil {
                map["CreatedAt"] = self.createdAt!
            }
            if self.customerClassification != nil {
                map["CustomerClassification"] = self.customerClassification!
            }
            if self.deductedAmountByCoupons != nil {
                map["DeductedAmountByCoupons"] = self.deductedAmountByCoupons!
            }
            if self.discountedPrice != nil {
                map["DiscountedPrice"] = self.discountedPrice!
            }
            if self.orderId != nil {
                map["OrderId"] = self.orderId!
            }
            if self.orderStatus != nil {
                map["OrderStatus"] = self.orderStatus!
            }
            if self.orderType != nil {
                map["OrderType"] = self.orderType!
            }
            if self.paidAt != nil {
                map["PaidAt"] = self.paidAt!
            }
            if self.payType != nil {
                map["PayType"] = self.payType!
            }
            if self.price != nil {
                map["Price"] = self.price!
            }
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.productName != nil {
                map["ProductName"] = self.productName!
            }
            if self.projectId != nil {
                map["ProjectId"] = self.projectId!
            }
            if self.subPartnerName != nil {
                map["SubPartnerName"] = self.subPartnerName!
            }
            if self.subPartnerUid != nil {
                map["SubPartnerUid"] = self.subPartnerUid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AmountDiscount"] as? Double {
                self.amountDiscount = value
            }
            if let value = dict["AmountDue"] as? Double {
                self.amountDue = value
            }
            if let value = dict["CreatedAt"] as? String {
                self.createdAt = value
            }
            if let value = dict["CustomerClassification"] as? String {
                self.customerClassification = value
            }
            if let value = dict["DeductedAmountByCoupons"] as? Double {
                self.deductedAmountByCoupons = value
            }
            if let value = dict["DiscountedPrice"] as? Double {
                self.discountedPrice = value
            }
            if let value = dict["OrderId"] as? Int64 {
                self.orderId = value
            }
            if let value = dict["OrderStatus"] as? Int32 {
                self.orderStatus = value
            }
            if let value = dict["OrderType"] as? String {
                self.orderType = value
            }
            if let value = dict["PaidAt"] as? String {
                self.paidAt = value
            }
            if let value = dict["PayType"] as? Int32 {
                self.payType = value
            }
            if let value = dict["Price"] as? Double {
                self.price = value
            }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["ProductName"] as? String {
                self.productName = value
            }
            if let value = dict["ProjectId"] as? Int64 {
                self.projectId = value
            }
            if let value = dict["SubPartnerName"] as? String {
                self.subPartnerName = value
            }
            if let value = dict["SubPartnerUid"] as? Int64 {
                self.subPartnerUid = value
            }
        }
    }
    public var code: String?

    public var data: [GetSubPartnerOrderListResponseBody.Data]?

    public var message: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [GetSubPartnerOrderListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = GetSubPartnerOrderListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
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
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class GetSubPartnerOrderListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSubPartnerOrderListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = GetSubPartnerOrderListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class IntelligenceDetailRequest : Tea.TeaModel {
    public var groupId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GroupId"] as? Int64 {
            self.groupId = value
        }
    }
}

public class IntelligenceDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var accountName: String?

        public var businessRelationType: Int32?

        public var customerName: String?

        public var employeeAccountName: String?

        public var feedbackInfo: String?

        public var feedbackOperator: String?

        public var feedbackStatus: String?

        public var feedbackTime: String?

        public var followDays: Int32?

        public var gmtCreate: String?

        public var groupId: Int64?

        public var groupStatus: Int32?

        public var intelligenceCount: Int32?

        public var latestIntelligenceTime: String?

        public var opportunityId: String?

        public var opportunityName: String?

        public var partnerPk: Int64?

        public var uid: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountName != nil {
                map["AccountName"] = self.accountName!
            }
            if self.businessRelationType != nil {
                map["BusinessRelationType"] = self.businessRelationType!
            }
            if self.customerName != nil {
                map["CustomerName"] = self.customerName!
            }
            if self.employeeAccountName != nil {
                map["EmployeeAccountName"] = self.employeeAccountName!
            }
            if self.feedbackInfo != nil {
                map["FeedbackInfo"] = self.feedbackInfo!
            }
            if self.feedbackOperator != nil {
                map["FeedbackOperator"] = self.feedbackOperator!
            }
            if self.feedbackStatus != nil {
                map["FeedbackStatus"] = self.feedbackStatus!
            }
            if self.feedbackTime != nil {
                map["FeedbackTime"] = self.feedbackTime!
            }
            if self.followDays != nil {
                map["FollowDays"] = self.followDays!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.groupId != nil {
                map["GroupId"] = self.groupId!
            }
            if self.groupStatus != nil {
                map["GroupStatus"] = self.groupStatus!
            }
            if self.intelligenceCount != nil {
                map["IntelligenceCount"] = self.intelligenceCount!
            }
            if self.latestIntelligenceTime != nil {
                map["LatestIntelligenceTime"] = self.latestIntelligenceTime!
            }
            if self.opportunityId != nil {
                map["OpportunityId"] = self.opportunityId!
            }
            if self.opportunityName != nil {
                map["OpportunityName"] = self.opportunityName!
            }
            if self.partnerPk != nil {
                map["PartnerPk"] = self.partnerPk!
            }
            if self.uid != nil {
                map["Uid"] = self.uid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountName"] as? String {
                self.accountName = value
            }
            if let value = dict["BusinessRelationType"] as? Int32 {
                self.businessRelationType = value
            }
            if let value = dict["CustomerName"] as? String {
                self.customerName = value
            }
            if let value = dict["EmployeeAccountName"] as? String {
                self.employeeAccountName = value
            }
            if let value = dict["FeedbackInfo"] as? String {
                self.feedbackInfo = value
            }
            if let value = dict["FeedbackOperator"] as? String {
                self.feedbackOperator = value
            }
            if let value = dict["FeedbackStatus"] as? String {
                self.feedbackStatus = value
            }
            if let value = dict["FeedbackTime"] as? String {
                self.feedbackTime = value
            }
            if let value = dict["FollowDays"] as? Int32 {
                self.followDays = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GroupId"] as? Int64 {
                self.groupId = value
            }
            if let value = dict["GroupStatus"] as? Int32 {
                self.groupStatus = value
            }
            if let value = dict["IntelligenceCount"] as? Int32 {
                self.intelligenceCount = value
            }
            if let value = dict["LatestIntelligenceTime"] as? String {
                self.latestIntelligenceTime = value
            }
            if let value = dict["OpportunityId"] as? String {
                self.opportunityId = value
            }
            if let value = dict["OpportunityName"] as? String {
                self.opportunityName = value
            }
            if let value = dict["PartnerPk"] as? Int64 {
                self.partnerPk = value
            }
            if let value = dict["Uid"] as? Int64 {
                self.uid = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: IntelligenceDetailResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = IntelligenceDetailResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class IntelligenceDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: IntelligenceDetailResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = IntelligenceDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class IntelligenceFeedbackRequest : Tea.TeaModel {
    public var feedbackInfo: String?

    public var feedbackJson: String?

    public var groupId: Int64?

    public var opportunityId: String?

    public var opportunityName: String?

    public var targetStatus: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.feedbackInfo != nil {
            map["FeedbackInfo"] = self.feedbackInfo!
        }
        if self.feedbackJson != nil {
            map["FeedbackJson"] = self.feedbackJson!
        }
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        if self.opportunityId != nil {
            map["OpportunityId"] = self.opportunityId!
        }
        if self.opportunityName != nil {
            map["OpportunityName"] = self.opportunityName!
        }
        if self.targetStatus != nil {
            map["TargetStatus"] = self.targetStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FeedbackInfo"] as? String {
            self.feedbackInfo = value
        }
        if let value = dict["FeedbackJson"] as? String {
            self.feedbackJson = value
        }
        if let value = dict["GroupId"] as? Int64 {
            self.groupId = value
        }
        if let value = dict["OpportunityId"] as? String {
            self.opportunityId = value
        }
        if let value = dict["OpportunityName"] as? String {
            self.opportunityName = value
        }
        if let value = dict["TargetStatus"] as? Int32 {
            self.targetStatus = value
        }
    }
}

public class IntelligenceFeedbackResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: Bool?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class IntelligenceFeedbackResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: IntelligenceFeedbackResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = IntelligenceFeedbackResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class IntelligenceListRequest : Tea.TeaModel {
    public var accountName: String?

    public var businessRelationType: Int32?

    public var customerName: String?

    public var employeeAccountName: String?

    public var followDaysMax: Int32?

    public var followDaysMin: Int32?

    public var gmtCreateEnd: String?

    public var gmtCreateStart: String?

    public var intelligenceName: String?

    public var intelligenceStatusList: [Int32]?

    public var orderDirection: String?

    public var orderField: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountName != nil {
            map["AccountName"] = self.accountName!
        }
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.customerName != nil {
            map["CustomerName"] = self.customerName!
        }
        if self.employeeAccountName != nil {
            map["EmployeeAccountName"] = self.employeeAccountName!
        }
        if self.followDaysMax != nil {
            map["FollowDaysMax"] = self.followDaysMax!
        }
        if self.followDaysMin != nil {
            map["FollowDaysMin"] = self.followDaysMin!
        }
        if self.gmtCreateEnd != nil {
            map["GmtCreateEnd"] = self.gmtCreateEnd!
        }
        if self.gmtCreateStart != nil {
            map["GmtCreateStart"] = self.gmtCreateStart!
        }
        if self.intelligenceName != nil {
            map["IntelligenceName"] = self.intelligenceName!
        }
        if self.intelligenceStatusList != nil {
            map["IntelligenceStatusList"] = self.intelligenceStatusList!
        }
        if self.orderDirection != nil {
            map["OrderDirection"] = self.orderDirection!
        }
        if self.orderField != nil {
            map["OrderField"] = self.orderField!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountName"] as? String {
            self.accountName = value
        }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CustomerName"] as? String {
            self.customerName = value
        }
        if let value = dict["EmployeeAccountName"] as? String {
            self.employeeAccountName = value
        }
        if let value = dict["FollowDaysMax"] as? Int32 {
            self.followDaysMax = value
        }
        if let value = dict["FollowDaysMin"] as? Int32 {
            self.followDaysMin = value
        }
        if let value = dict["GmtCreateEnd"] as? String {
            self.gmtCreateEnd = value
        }
        if let value = dict["GmtCreateStart"] as? String {
            self.gmtCreateStart = value
        }
        if let value = dict["IntelligenceName"] as? String {
            self.intelligenceName = value
        }
        if let value = dict["IntelligenceStatusList"] as? [Int32] {
            self.intelligenceStatusList = value
        }
        if let value = dict["OrderDirection"] as? String {
            self.orderDirection = value
        }
        if let value = dict["OrderField"] as? String {
            self.orderField = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class IntelligenceListShrinkRequest : Tea.TeaModel {
    public var accountName: String?

    public var businessRelationType: Int32?

    public var customerName: String?

    public var employeeAccountName: String?

    public var followDaysMax: Int32?

    public var followDaysMin: Int32?

    public var gmtCreateEnd: String?

    public var gmtCreateStart: String?

    public var intelligenceName: String?

    public var intelligenceStatusListShrink: String?

    public var orderDirection: String?

    public var orderField: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accountName != nil {
            map["AccountName"] = self.accountName!
        }
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.customerName != nil {
            map["CustomerName"] = self.customerName!
        }
        if self.employeeAccountName != nil {
            map["EmployeeAccountName"] = self.employeeAccountName!
        }
        if self.followDaysMax != nil {
            map["FollowDaysMax"] = self.followDaysMax!
        }
        if self.followDaysMin != nil {
            map["FollowDaysMin"] = self.followDaysMin!
        }
        if self.gmtCreateEnd != nil {
            map["GmtCreateEnd"] = self.gmtCreateEnd!
        }
        if self.gmtCreateStart != nil {
            map["GmtCreateStart"] = self.gmtCreateStart!
        }
        if self.intelligenceName != nil {
            map["IntelligenceName"] = self.intelligenceName!
        }
        if self.intelligenceStatusListShrink != nil {
            map["IntelligenceStatusList"] = self.intelligenceStatusListShrink!
        }
        if self.orderDirection != nil {
            map["OrderDirection"] = self.orderDirection!
        }
        if self.orderField != nil {
            map["OrderField"] = self.orderField!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccountName"] as? String {
            self.accountName = value
        }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CustomerName"] as? String {
            self.customerName = value
        }
        if let value = dict["EmployeeAccountName"] as? String {
            self.employeeAccountName = value
        }
        if let value = dict["FollowDaysMax"] as? Int32 {
            self.followDaysMax = value
        }
        if let value = dict["FollowDaysMin"] as? Int32 {
            self.followDaysMin = value
        }
        if let value = dict["GmtCreateEnd"] as? String {
            self.gmtCreateEnd = value
        }
        if let value = dict["GmtCreateStart"] as? String {
            self.gmtCreateStart = value
        }
        if let value = dict["IntelligenceName"] as? String {
            self.intelligenceName = value
        }
        if let value = dict["IntelligenceStatusList"] as? String {
            self.intelligenceStatusListShrink = value
        }
        if let value = dict["OrderDirection"] as? String {
            self.orderDirection = value
        }
        if let value = dict["OrderField"] as? String {
            self.orderField = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class IntelligenceListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class IntelligenceList : Tea.TeaModel {
            public var businessRelationType: Int32?

            public var customerName: String?

            public var gmtCreate: String?

            public var id: Int64?

            public var intelligenceId: String?

            public var intelligenceName: String?

            public var intelligenceStatus: Int32?

            public var intelligenceType: Int32?

            public var recommendReason: String?

            public var uid: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.businessRelationType != nil {
                    map["BusinessRelationType"] = self.businessRelationType!
                }
                if self.customerName != nil {
                    map["CustomerName"] = self.customerName!
                }
                if self.gmtCreate != nil {
                    map["GmtCreate"] = self.gmtCreate!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.intelligenceId != nil {
                    map["IntelligenceId"] = self.intelligenceId!
                }
                if self.intelligenceName != nil {
                    map["IntelligenceName"] = self.intelligenceName!
                }
                if self.intelligenceStatus != nil {
                    map["IntelligenceStatus"] = self.intelligenceStatus!
                }
                if self.intelligenceType != nil {
                    map["IntelligenceType"] = self.intelligenceType!
                }
                if self.recommendReason != nil {
                    map["RecommendReason"] = self.recommendReason!
                }
                if self.uid != nil {
                    map["Uid"] = self.uid!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BusinessRelationType"] as? Int32 {
                    self.businessRelationType = value
                }
                if let value = dict["CustomerName"] as? String {
                    self.customerName = value
                }
                if let value = dict["GmtCreate"] as? String {
                    self.gmtCreate = value
                }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["IntelligenceId"] as? String {
                    self.intelligenceId = value
                }
                if let value = dict["IntelligenceName"] as? String {
                    self.intelligenceName = value
                }
                if let value = dict["IntelligenceStatus"] as? Int32 {
                    self.intelligenceStatus = value
                }
                if let value = dict["IntelligenceType"] as? Int32 {
                    self.intelligenceType = value
                }
                if let value = dict["RecommendReason"] as? String {
                    self.recommendReason = value
                }
                if let value = dict["Uid"] as? Int64 {
                    self.uid = value
                }
            }
        }
        public var accountName: String?

        public var businessRelationType: Int32?

        public var customerName: String?

        public var employeeAccountName: String?

        public var followDays: Int32?

        public var gmtCreate: String?

        public var groupId: Int64?

        public var groupStatus: Int32?

        public var intelligenceCount: Int32?

        public var intelligenceList: [IntelligenceListResponseBody.Data.IntelligenceList]?

        public var latestIntelligenceTime: String?

        public var partnerPk: Int64?

        public var uid: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accountName != nil {
                map["AccountName"] = self.accountName!
            }
            if self.businessRelationType != nil {
                map["BusinessRelationType"] = self.businessRelationType!
            }
            if self.customerName != nil {
                map["CustomerName"] = self.customerName!
            }
            if self.employeeAccountName != nil {
                map["EmployeeAccountName"] = self.employeeAccountName!
            }
            if self.followDays != nil {
                map["FollowDays"] = self.followDays!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.groupId != nil {
                map["GroupId"] = self.groupId!
            }
            if self.groupStatus != nil {
                map["GroupStatus"] = self.groupStatus!
            }
            if self.intelligenceCount != nil {
                map["IntelligenceCount"] = self.intelligenceCount!
            }
            if self.intelligenceList != nil {
                var tmp : [Any] = []
                for k in self.intelligenceList! {
                    tmp.append(k.toMap())
                }
                map["IntelligenceList"] = tmp
            }
            if self.latestIntelligenceTime != nil {
                map["LatestIntelligenceTime"] = self.latestIntelligenceTime!
            }
            if self.partnerPk != nil {
                map["PartnerPk"] = self.partnerPk!
            }
            if self.uid != nil {
                map["Uid"] = self.uid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountName"] as? String {
                self.accountName = value
            }
            if let value = dict["BusinessRelationType"] as? Int32 {
                self.businessRelationType = value
            }
            if let value = dict["CustomerName"] as? String {
                self.customerName = value
            }
            if let value = dict["EmployeeAccountName"] as? String {
                self.employeeAccountName = value
            }
            if let value = dict["FollowDays"] as? Int32 {
                self.followDays = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["GroupId"] as? Int64 {
                self.groupId = value
            }
            if let value = dict["GroupStatus"] as? Int32 {
                self.groupStatus = value
            }
            if let value = dict["IntelligenceCount"] as? Int32 {
                self.intelligenceCount = value
            }
            if let value = dict["IntelligenceList"] as? [Any?] {
                var tmp : [IntelligenceListResponseBody.Data.IntelligenceList] = []
                for v in value {
                    if v != nil {
                        var model = IntelligenceListResponseBody.Data.IntelligenceList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.intelligenceList = tmp
            }
            if let value = dict["LatestIntelligenceTime"] as? String {
                self.latestIntelligenceTime = value
            }
            if let value = dict["PartnerPk"] as? Int64 {
                self.partnerPk = value
            }
            if let value = dict["Uid"] as? Int64 {
                self.uid = value
            }
        }
    }
    public class PageInfo : Tea.TeaModel {
        public var page: Int32?

        public var pageSize: Int32?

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
            if self.page != nil {
                map["Page"] = self.page!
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
            if let value = dict["Page"] as? Int32 {
                self.page = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: [IntelligenceListResponseBody.Data]?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

    public var nextToken: String?

    public var pageInfo: IntelligenceListResponseBody.PageInfo?

    public var pageNo: Int32?

    public var pageSize: Int32?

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
        try self.pageInfo?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.pageInfo != nil {
            map["PageInfo"] = self.pageInfo?.toMap()
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [IntelligenceListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = IntelligenceListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["PageInfo"] as? [String: Any?] {
            var model = IntelligenceListResponseBody.PageInfo()
            model.fromMap(value)
            self.pageInfo = model
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class IntelligenceListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: IntelligenceListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = IntelligenceListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class IntelligenceProcessRecordsRequest : Tea.TeaModel {
    public var groupId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.groupId != nil {
            map["GroupId"] = self.groupId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GroupId"] as? Int64 {
            self.groupId = value
        }
    }
}

public class IntelligenceProcessRecordsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var callSummary: String?

        public var feedbackInfo: String?

        public var gmtCreate: String?

        public var noIntentionReason: String?

        public var operatorEmpId: String?

        public var operatorName: String?

        public var recordType: String?

        public var statusAfter: Int32?

        public var statusBefore: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.callSummary != nil {
                map["CallSummary"] = self.callSummary!
            }
            if self.feedbackInfo != nil {
                map["FeedbackInfo"] = self.feedbackInfo!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.noIntentionReason != nil {
                map["NoIntentionReason"] = self.noIntentionReason!
            }
            if self.operatorEmpId != nil {
                map["OperatorEmpId"] = self.operatorEmpId!
            }
            if self.operatorName != nil {
                map["OperatorName"] = self.operatorName!
            }
            if self.recordType != nil {
                map["RecordType"] = self.recordType!
            }
            if self.statusAfter != nil {
                map["StatusAfter"] = self.statusAfter!
            }
            if self.statusBefore != nil {
                map["StatusBefore"] = self.statusBefore!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CallSummary"] as? String {
                self.callSummary = value
            }
            if let value = dict["FeedbackInfo"] as? String {
                self.feedbackInfo = value
            }
            if let value = dict["GmtCreate"] as? String {
                self.gmtCreate = value
            }
            if let value = dict["NoIntentionReason"] as? String {
                self.noIntentionReason = value
            }
            if let value = dict["OperatorEmpId"] as? String {
                self.operatorEmpId = value
            }
            if let value = dict["OperatorName"] as? String {
                self.operatorName = value
            }
            if let value = dict["RecordType"] as? String {
                self.recordType = value
            }
            if let value = dict["StatusAfter"] as? Int32 {
                self.statusAfter = value
            }
            if let value = dict["StatusBefore"] as? Int32 {
                self.statusBefore = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: [IntelligenceProcessRecordsResponseBody.Data]?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [IntelligenceProcessRecordsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = IntelligenceProcessRecordsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class IntelligenceProcessRecordsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: IntelligenceProcessRecordsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = IntelligenceProcessRecordsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LeadsDetailRequest : Tea.TeaModel {
    public var leadsId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.leadsId != nil {
            map["LeadsId"] = self.leadsId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["LeadsId"] as? Int64 {
            self.leadsId = value
        }
    }
}

public class LeadsDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var assignedEmpId: String?

        public var assignedEmpName: String?

        public var cid: Int64?

        public var customerName: String?

        public var gmtCreate: Int64?

        public var gmtLastOperate: Int64?

        public var gmtProtectionEnd: Int64?

        public var id: Int64?

        public var leadsName: String?

        public var leadsStatus: Int32?

        public var leadsTag: String?

        public var leadsType: Int32?

        public var operatorName: String?

        public var recommendReason: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.assignedEmpId != nil {
                map["AssignedEmpId"] = self.assignedEmpId!
            }
            if self.assignedEmpName != nil {
                map["AssignedEmpName"] = self.assignedEmpName!
            }
            if self.cid != nil {
                map["Cid"] = self.cid!
            }
            if self.customerName != nil {
                map["CustomerName"] = self.customerName!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.gmtLastOperate != nil {
                map["GmtLastOperate"] = self.gmtLastOperate!
            }
            if self.gmtProtectionEnd != nil {
                map["GmtProtectionEnd"] = self.gmtProtectionEnd!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.leadsName != nil {
                map["LeadsName"] = self.leadsName!
            }
            if self.leadsStatus != nil {
                map["LeadsStatus"] = self.leadsStatus!
            }
            if self.leadsTag != nil {
                map["LeadsTag"] = self.leadsTag!
            }
            if self.leadsType != nil {
                map["LeadsType"] = self.leadsType!
            }
            if self.operatorName != nil {
                map["OperatorName"] = self.operatorName!
            }
            if self.recommendReason != nil {
                map["RecommendReason"] = self.recommendReason!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AssignedEmpId"] as? String {
                self.assignedEmpId = value
            }
            if let value = dict["AssignedEmpName"] as? String {
                self.assignedEmpName = value
            }
            if let value = dict["Cid"] as? Int64 {
                self.cid = value
            }
            if let value = dict["CustomerName"] as? String {
                self.customerName = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["GmtLastOperate"] as? Int64 {
                self.gmtLastOperate = value
            }
            if let value = dict["GmtProtectionEnd"] as? Int64 {
                self.gmtProtectionEnd = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["LeadsName"] as? String {
                self.leadsName = value
            }
            if let value = dict["LeadsStatus"] as? Int32 {
                self.leadsStatus = value
            }
            if let value = dict["LeadsTag"] as? String {
                self.leadsTag = value
            }
            if let value = dict["LeadsType"] as? Int32 {
                self.leadsType = value
            }
            if let value = dict["OperatorName"] as? String {
                self.operatorName = value
            }
            if let value = dict["RecommendReason"] as? String {
                self.recommendReason = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: LeadsDetailResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = LeadsDetailResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class LeadsDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LeadsDetailResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LeadsDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LeadsListRequest : Tea.TeaModel {
    public var assignedEmpId: String?

    public var businessRelationType: Int32?

    public var customerName: String?

    public var gmtCreateEnd: Int64?

    public var gmtCreateStart: Int64?

    public var gmtProtectionEndEnd: Int64?

    public var gmtProtectionEndStart: Int64?

    public var leadsName: String?

    public var leadsStatus: Int32?

    public var leadsTag: String?

    public var orderDirection: String?

    public var orderField: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.assignedEmpId != nil {
            map["AssignedEmpId"] = self.assignedEmpId!
        }
        if self.businessRelationType != nil {
            map["BusinessRelationType"] = self.businessRelationType!
        }
        if self.customerName != nil {
            map["CustomerName"] = self.customerName!
        }
        if self.gmtCreateEnd != nil {
            map["GmtCreateEnd"] = self.gmtCreateEnd!
        }
        if self.gmtCreateStart != nil {
            map["GmtCreateStart"] = self.gmtCreateStart!
        }
        if self.gmtProtectionEndEnd != nil {
            map["GmtProtectionEndEnd"] = self.gmtProtectionEndEnd!
        }
        if self.gmtProtectionEndStart != nil {
            map["GmtProtectionEndStart"] = self.gmtProtectionEndStart!
        }
        if self.leadsName != nil {
            map["LeadsName"] = self.leadsName!
        }
        if self.leadsStatus != nil {
            map["LeadsStatus"] = self.leadsStatus!
        }
        if self.leadsTag != nil {
            map["LeadsTag"] = self.leadsTag!
        }
        if self.orderDirection != nil {
            map["OrderDirection"] = self.orderDirection!
        }
        if self.orderField != nil {
            map["OrderField"] = self.orderField!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AssignedEmpId"] as? String {
            self.assignedEmpId = value
        }
        if let value = dict["BusinessRelationType"] as? Int32 {
            self.businessRelationType = value
        }
        if let value = dict["CustomerName"] as? String {
            self.customerName = value
        }
        if let value = dict["GmtCreateEnd"] as? Int64 {
            self.gmtCreateEnd = value
        }
        if let value = dict["GmtCreateStart"] as? Int64 {
            self.gmtCreateStart = value
        }
        if let value = dict["GmtProtectionEndEnd"] as? Int64 {
            self.gmtProtectionEndEnd = value
        }
        if let value = dict["GmtProtectionEndStart"] as? Int64 {
            self.gmtProtectionEndStart = value
        }
        if let value = dict["LeadsName"] as? String {
            self.leadsName = value
        }
        if let value = dict["LeadsStatus"] as? Int32 {
            self.leadsStatus = value
        }
        if let value = dict["LeadsTag"] as? String {
            self.leadsTag = value
        }
        if let value = dict["OrderDirection"] as? String {
            self.orderDirection = value
        }
        if let value = dict["OrderField"] as? String {
            self.orderField = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class LeadsListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public var assignedEmpId: String?

            public var assignedEmpName: String?

            public var businessRelationType: Int32?

            public var customerName: String?

            public var gmtCreate: Int64?

            public var gmtLastOperate: Int64?

            public var gmtProtectionEnd: Int64?

            public var id: Int64?

            public var leadsName: String?

            public var leadsStatus: Int32?

            public var leadsTag: String?

            public var leadsType: Int32?

            public var operatorName: String?

            public var recommendReason: String?

            public var reportCount: Int32?

            public var reportSuccessCount: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.assignedEmpId != nil {
                    map["AssignedEmpId"] = self.assignedEmpId!
                }
                if self.assignedEmpName != nil {
                    map["AssignedEmpName"] = self.assignedEmpName!
                }
                if self.businessRelationType != nil {
                    map["BusinessRelationType"] = self.businessRelationType!
                }
                if self.customerName != nil {
                    map["CustomerName"] = self.customerName!
                }
                if self.gmtCreate != nil {
                    map["GmtCreate"] = self.gmtCreate!
                }
                if self.gmtLastOperate != nil {
                    map["GmtLastOperate"] = self.gmtLastOperate!
                }
                if self.gmtProtectionEnd != nil {
                    map["GmtProtectionEnd"] = self.gmtProtectionEnd!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.leadsName != nil {
                    map["LeadsName"] = self.leadsName!
                }
                if self.leadsStatus != nil {
                    map["LeadsStatus"] = self.leadsStatus!
                }
                if self.leadsTag != nil {
                    map["LeadsTag"] = self.leadsTag!
                }
                if self.leadsType != nil {
                    map["LeadsType"] = self.leadsType!
                }
                if self.operatorName != nil {
                    map["OperatorName"] = self.operatorName!
                }
                if self.recommendReason != nil {
                    map["RecommendReason"] = self.recommendReason!
                }
                if self.reportCount != nil {
                    map["ReportCount"] = self.reportCount!
                }
                if self.reportSuccessCount != nil {
                    map["ReportSuccessCount"] = self.reportSuccessCount!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AssignedEmpId"] as? String {
                    self.assignedEmpId = value
                }
                if let value = dict["AssignedEmpName"] as? String {
                    self.assignedEmpName = value
                }
                if let value = dict["BusinessRelationType"] as? Int32 {
                    self.businessRelationType = value
                }
                if let value = dict["CustomerName"] as? String {
                    self.customerName = value
                }
                if let value = dict["GmtCreate"] as? Int64 {
                    self.gmtCreate = value
                }
                if let value = dict["GmtLastOperate"] as? Int64 {
                    self.gmtLastOperate = value
                }
                if let value = dict["GmtProtectionEnd"] as? Int64 {
                    self.gmtProtectionEnd = value
                }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["LeadsName"] as? String {
                    self.leadsName = value
                }
                if let value = dict["LeadsStatus"] as? Int32 {
                    self.leadsStatus = value
                }
                if let value = dict["LeadsTag"] as? String {
                    self.leadsTag = value
                }
                if let value = dict["LeadsType"] as? Int32 {
                    self.leadsType = value
                }
                if let value = dict["OperatorName"] as? String {
                    self.operatorName = value
                }
                if let value = dict["RecommendReason"] as? String {
                    self.recommendReason = value
                }
                if let value = dict["ReportCount"] as? Int32 {
                    self.reportCount = value
                }
                if let value = dict["ReportSuccessCount"] as? Int32 {
                    self.reportSuccessCount = value
                }
            }
        }
        public class PageInfo : Tea.TeaModel {
            public var page: Int32?

            public var pageSize: Int32?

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
                if self.page != nil {
                    map["Page"] = self.page!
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
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
                if let value = dict["PageSize"] as? Int32 {
                    self.pageSize = value
                }
                if let value = dict["Total"] as? Int32 {
                    self.total = value
                }
            }
        }
        public var accessDeniedDetail: String?

        public var code: String?

        public var data: [LeadsListResponseBody.Data.Data]?

        public var httpStatusCode: Int32?

        public var message: String?

        public var msg: String?

        public var nextToken: String?

        public var pageInfo: LeadsListResponseBody.Data.PageInfo?

        public var pageNo: Int32?

        public var pageSize: Int32?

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
            try self.pageInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessDeniedDetail != nil {
                map["AccessDeniedDetail"] = self.accessDeniedDetail!
            }
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.httpStatusCode != nil {
                map["HttpStatusCode"] = self.httpStatusCode!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.msg != nil {
                map["Msg"] = self.msg!
            }
            if self.nextToken != nil {
                map["NextToken"] = self.nextToken!
            }
            if self.pageInfo != nil {
                map["PageInfo"] = self.pageInfo?.toMap()
            }
            if self.pageNo != nil {
                map["PageNo"] = self.pageNo!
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
            if let value = dict["AccessDeniedDetail"] as? String {
                self.accessDeniedDetail = value
            }
            if let value = dict["Code"] as? String {
                self.code = value
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [LeadsListResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = LeadsListResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["HttpStatusCode"] as? Int32 {
                self.httpStatusCode = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["Msg"] as? String {
                self.msg = value
            }
            if let value = dict["NextToken"] as? String {
                self.nextToken = value
            }
            if let value = dict["PageInfo"] as? [String: Any?] {
                var model = LeadsListResponseBody.Data.PageInfo()
                model.fromMap(value)
                self.pageInfo = model
            }
            if let value = dict["PageNo"] as? Int32 {
                self.pageNo = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["RequestId"] as? String {
                self.requestId = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: LeadsListResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = LeadsListResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class LeadsListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LeadsListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LeadsListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LeadsProcessRecordsRequest : Tea.TeaModel {
    public var leadsId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.leadsId != nil {
            map["LeadsId"] = self.leadsId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["LeadsId"] as? Int64 {
            self.leadsId = value
        }
    }
}

public class LeadsProcessRecordsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var callSummary: String?

        public var feedbackInfo: String?

        public var gmtCreate: Int64?

        public var leadsStatusAfter: Int32?

        public var leadsStatusBefore: Int32?

        public var noIntentionReason: String?

        public var operatorName: String?

        public var recordType: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.callSummary != nil {
                map["CallSummary"] = self.callSummary!
            }
            if self.feedbackInfo != nil {
                map["FeedbackInfo"] = self.feedbackInfo!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.leadsStatusAfter != nil {
                map["LeadsStatusAfter"] = self.leadsStatusAfter!
            }
            if self.leadsStatusBefore != nil {
                map["LeadsStatusBefore"] = self.leadsStatusBefore!
            }
            if self.noIntentionReason != nil {
                map["NoIntentionReason"] = self.noIntentionReason!
            }
            if self.operatorName != nil {
                map["OperatorName"] = self.operatorName!
            }
            if self.recordType != nil {
                map["RecordType"] = self.recordType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CallSummary"] as? String {
                self.callSummary = value
            }
            if let value = dict["FeedbackInfo"] as? String {
                self.feedbackInfo = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["LeadsStatusAfter"] as? Int32 {
                self.leadsStatusAfter = value
            }
            if let value = dict["LeadsStatusBefore"] as? Int32 {
                self.leadsStatusBefore = value
            }
            if let value = dict["NoIntentionReason"] as? String {
                self.noIntentionReason = value
            }
            if let value = dict["OperatorName"] as? String {
                self.operatorName = value
            }
            if let value = dict["RecordType"] as? String {
                self.recordType = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: [LeadsProcessRecordsResponseBody.Data]?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [LeadsProcessRecordsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = LeadsProcessRecordsResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class LeadsProcessRecordsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LeadsProcessRecordsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LeadsProcessRecordsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LeadsReportRecordsRequest : Tea.TeaModel {
    public var leadsId: Int64?

    public var pageNo: Int32?

    public var pageSize: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.leadsId != nil {
            map["LeadsId"] = self.leadsId!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["LeadsId"] as? Int64 {
            self.leadsId = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class LeadsReportRecordsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public var contactName: String?

            public var endUserUid: Int64?

            public var gmtCreate: Int64?

            public var id: Int64?

            public var mobile: String?

            public var name: String?

            public var operatorName: String?

            public var remarks: String?

            public var reportStatus: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.contactName != nil {
                    map["ContactName"] = self.contactName!
                }
                if self.endUserUid != nil {
                    map["EndUserUid"] = self.endUserUid!
                }
                if self.gmtCreate != nil {
                    map["GmtCreate"] = self.gmtCreate!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.mobile != nil {
                    map["Mobile"] = self.mobile!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.operatorName != nil {
                    map["OperatorName"] = self.operatorName!
                }
                if self.remarks != nil {
                    map["Remarks"] = self.remarks!
                }
                if self.reportStatus != nil {
                    map["ReportStatus"] = self.reportStatus!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ContactName"] as? String {
                    self.contactName = value
                }
                if let value = dict["EndUserUid"] as? Int64 {
                    self.endUserUid = value
                }
                if let value = dict["GmtCreate"] as? Int64 {
                    self.gmtCreate = value
                }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["Mobile"] as? String {
                    self.mobile = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["OperatorName"] as? String {
                    self.operatorName = value
                }
                if let value = dict["Remarks"] as? String {
                    self.remarks = value
                }
                if let value = dict["ReportStatus"] as? Int32 {
                    self.reportStatus = value
                }
            }
        }
        public class PageInfo : Tea.TeaModel {
            public var page: Int32?

            public var pageSize: Int32?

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
                if self.page != nil {
                    map["Page"] = self.page!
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
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
                if let value = dict["PageSize"] as? Int32 {
                    self.pageSize = value
                }
                if let value = dict["Total"] as? Int32 {
                    self.total = value
                }
            }
        }
        public var accessDeniedDetail: String?

        public var code: String?

        public var data: [LeadsReportRecordsResponseBody.Data.Data]?

        public var httpStatusCode: Int32?

        public var message: String?

        public var msg: String?

        public var nextToken: String?

        public var pageInfo: LeadsReportRecordsResponseBody.Data.PageInfo?

        public var pageNo: Int32?

        public var pageSize: Int32?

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
            try self.pageInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessDeniedDetail != nil {
                map["AccessDeniedDetail"] = self.accessDeniedDetail!
            }
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.httpStatusCode != nil {
                map["HttpStatusCode"] = self.httpStatusCode!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.msg != nil {
                map["Msg"] = self.msg!
            }
            if self.nextToken != nil {
                map["NextToken"] = self.nextToken!
            }
            if self.pageInfo != nil {
                map["PageInfo"] = self.pageInfo?.toMap()
            }
            if self.pageNo != nil {
                map["PageNo"] = self.pageNo!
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
            if let value = dict["AccessDeniedDetail"] as? String {
                self.accessDeniedDetail = value
            }
            if let value = dict["Code"] as? String {
                self.code = value
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [LeadsReportRecordsResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = LeadsReportRecordsResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["HttpStatusCode"] as? Int32 {
                self.httpStatusCode = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["Msg"] as? String {
                self.msg = value
            }
            if let value = dict["NextToken"] as? String {
                self.nextToken = value
            }
            if let value = dict["PageInfo"] as? [String: Any?] {
                var model = LeadsReportRecordsResponseBody.Data.PageInfo()
                model.fromMap(value)
                self.pageInfo = model
            }
            if let value = dict["PageNo"] as? Int32 {
                self.pageNo = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["RequestId"] as? String {
                self.requestId = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: LeadsReportRecordsResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = LeadsReportRecordsResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class LeadsReportRecordsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LeadsReportRecordsResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LeadsReportRecordsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class LeadsSubmitFeedbackRequest : Tea.TeaModel {
    public var feedbackInfo: String?

    public var feedbackJson: String?

    public var leadsId: Int64?

    public var leadsStatus: Int32?

    public var noIntentionReason: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.feedbackInfo != nil {
            map["FeedbackInfo"] = self.feedbackInfo!
        }
        if self.feedbackJson != nil {
            map["FeedbackJson"] = self.feedbackJson!
        }
        if self.leadsId != nil {
            map["LeadsId"] = self.leadsId!
        }
        if self.leadsStatus != nil {
            map["LeadsStatus"] = self.leadsStatus!
        }
        if self.noIntentionReason != nil {
            map["NoIntentionReason"] = self.noIntentionReason!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FeedbackInfo"] as? String {
            self.feedbackInfo = value
        }
        if let value = dict["FeedbackJson"] as? String {
            self.feedbackJson = value
        }
        if let value = dict["LeadsId"] as? Int64 {
            self.leadsId = value
        }
        if let value = dict["LeadsStatus"] as? Int32 {
            self.leadsStatus = value
        }
        if let value = dict["NoIntentionReason"] as? String {
            self.noIntentionReason = value
        }
    }
}

public class LeadsSubmitFeedbackResponseBody : Tea.TeaModel {
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: Bool?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            map["Data"] = self.data!
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? Bool {
            self.data = value
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class LeadsSubmitFeedbackResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: LeadsSubmitFeedbackResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = LeadsSubmitFeedbackResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class OutboundQueryRecordListRequest : Tea.TeaModel {
    public var callStatus: Int32?

    public var callTimeEnd: String?

    public var callTimeStart: String?

    public var callerName: String?

    public var customerName: String?

    public var language: String?

    public var leadName: String?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var phoneLast4: String?

    public var sortField: String?

    public var sortOrder: String?

    public var viewPartnerUid: Int64?

    public var viewRamUid: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.callStatus != nil {
            map["CallStatus"] = self.callStatus!
        }
        if self.callTimeEnd != nil {
            map["CallTimeEnd"] = self.callTimeEnd!
        }
        if self.callTimeStart != nil {
            map["CallTimeStart"] = self.callTimeStart!
        }
        if self.callerName != nil {
            map["CallerName"] = self.callerName!
        }
        if self.customerName != nil {
            map["CustomerName"] = self.customerName!
        }
        if self.language != nil {
            map["Language"] = self.language!
        }
        if self.leadName != nil {
            map["LeadName"] = self.leadName!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.phoneLast4 != nil {
            map["PhoneLast4"] = self.phoneLast4!
        }
        if self.sortField != nil {
            map["SortField"] = self.sortField!
        }
        if self.sortOrder != nil {
            map["SortOrder"] = self.sortOrder!
        }
        if self.viewPartnerUid != nil {
            map["ViewPartnerUid"] = self.viewPartnerUid!
        }
        if self.viewRamUid != nil {
            map["ViewRamUid"] = self.viewRamUid!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CallStatus"] as? Int32 {
            self.callStatus = value
        }
        if let value = dict["CallTimeEnd"] as? String {
            self.callTimeEnd = value
        }
        if let value = dict["CallTimeStart"] as? String {
            self.callTimeStart = value
        }
        if let value = dict["CallerName"] as? String {
            self.callerName = value
        }
        if let value = dict["CustomerName"] as? String {
            self.customerName = value
        }
        if let value = dict["Language"] as? String {
            self.language = value
        }
        if let value = dict["LeadName"] as? String {
            self.leadName = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["PhoneLast4"] as? String {
            self.phoneLast4 = value
        }
        if let value = dict["SortField"] as? String {
            self.sortField = value
        }
        if let value = dict["SortOrder"] as? String {
            self.sortOrder = value
        }
        if let value = dict["ViewPartnerUid"] as? Int64 {
            self.viewPartnerUid = value
        }
        if let value = dict["ViewRamUid"] as? Int64 {
            self.viewRamUid = value
        }
    }
}

public class OutboundQueryRecordListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Data : Tea.TeaModel {
            public var asrText: String?

            public var asrTextShow: String?

            public var callDuration: Int64?

            public var callEndTime: String?

            public var callStartTime: String?

            public var callStatus: Int32?

            public var callStatusName: String?

            public var callerName: String?

            public var contactName: String?

            public var contactPhone: String?

            public var ctiId: String?

            public var customerAccountName: String?

            public var customerName: String?

            public var customerUid: String?

            public var gmtCreate: String?

            public var hasAsrText: Bool?

            public var hasRecording: Bool?

            public var leadName: String?

            public var recordingUrl: String?

            public var summary: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.asrText != nil {
                    map["AsrText"] = self.asrText!
                }
                if self.asrTextShow != nil {
                    map["AsrTextShow"] = self.asrTextShow!
                }
                if self.callDuration != nil {
                    map["CallDuration"] = self.callDuration!
                }
                if self.callEndTime != nil {
                    map["CallEndTime"] = self.callEndTime!
                }
                if self.callStartTime != nil {
                    map["CallStartTime"] = self.callStartTime!
                }
                if self.callStatus != nil {
                    map["CallStatus"] = self.callStatus!
                }
                if self.callStatusName != nil {
                    map["CallStatusName"] = self.callStatusName!
                }
                if self.callerName != nil {
                    map["CallerName"] = self.callerName!
                }
                if self.contactName != nil {
                    map["ContactName"] = self.contactName!
                }
                if self.contactPhone != nil {
                    map["ContactPhone"] = self.contactPhone!
                }
                if self.ctiId != nil {
                    map["CtiId"] = self.ctiId!
                }
                if self.customerAccountName != nil {
                    map["CustomerAccountName"] = self.customerAccountName!
                }
                if self.customerName != nil {
                    map["CustomerName"] = self.customerName!
                }
                if self.customerUid != nil {
                    map["CustomerUid"] = self.customerUid!
                }
                if self.gmtCreate != nil {
                    map["GmtCreate"] = self.gmtCreate!
                }
                if self.hasAsrText != nil {
                    map["HasAsrText"] = self.hasAsrText!
                }
                if self.hasRecording != nil {
                    map["HasRecording"] = self.hasRecording!
                }
                if self.leadName != nil {
                    map["LeadName"] = self.leadName!
                }
                if self.recordingUrl != nil {
                    map["RecordingUrl"] = self.recordingUrl!
                }
                if self.summary != nil {
                    map["Summary"] = self.summary!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AsrText"] as? String {
                    self.asrText = value
                }
                if let value = dict["AsrTextShow"] as? String {
                    self.asrTextShow = value
                }
                if let value = dict["CallDuration"] as? Int64 {
                    self.callDuration = value
                }
                if let value = dict["CallEndTime"] as? String {
                    self.callEndTime = value
                }
                if let value = dict["CallStartTime"] as? String {
                    self.callStartTime = value
                }
                if let value = dict["CallStatus"] as? Int32 {
                    self.callStatus = value
                }
                if let value = dict["CallStatusName"] as? String {
                    self.callStatusName = value
                }
                if let value = dict["CallerName"] as? String {
                    self.callerName = value
                }
                if let value = dict["ContactName"] as? String {
                    self.contactName = value
                }
                if let value = dict["ContactPhone"] as? String {
                    self.contactPhone = value
                }
                if let value = dict["CtiId"] as? String {
                    self.ctiId = value
                }
                if let value = dict["CustomerAccountName"] as? String {
                    self.customerAccountName = value
                }
                if let value = dict["CustomerName"] as? String {
                    self.customerName = value
                }
                if let value = dict["CustomerUid"] as? String {
                    self.customerUid = value
                }
                if let value = dict["GmtCreate"] as? String {
                    self.gmtCreate = value
                }
                if let value = dict["HasAsrText"] as? Bool {
                    self.hasAsrText = value
                }
                if let value = dict["HasRecording"] as? Bool {
                    self.hasRecording = value
                }
                if let value = dict["LeadName"] as? String {
                    self.leadName = value
                }
                if let value = dict["RecordingUrl"] as? String {
                    self.recordingUrl = value
                }
                if let value = dict["Summary"] as? String {
                    self.summary = value
                }
            }
        }
        public class PageInfo : Tea.TeaModel {
            public var page: Int32?

            public var pageSize: Int32?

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
                if self.page != nil {
                    map["Page"] = self.page!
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
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
                if let value = dict["PageSize"] as? Int32 {
                    self.pageSize = value
                }
                if let value = dict["Total"] as? Int32 {
                    self.total = value
                }
            }
        }
        public var accessDeniedDetail: String?

        public var code: String?

        public var data: [OutboundQueryRecordListResponseBody.Data.Data]?

        public var httpStatusCode: Int32?

        public var message: String?

        public var msg: String?

        public var pageInfo: OutboundQueryRecordListResponseBody.Data.PageInfo?

        public var pageNo: Int32?

        public var pageSize: Int32?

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
            try self.pageInfo?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.accessDeniedDetail != nil {
                map["AccessDeniedDetail"] = self.accessDeniedDetail!
            }
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.httpStatusCode != nil {
                map["HttpStatusCode"] = self.httpStatusCode!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.msg != nil {
                map["Msg"] = self.msg!
            }
            if self.pageInfo != nil {
                map["PageInfo"] = self.pageInfo?.toMap()
            }
            if self.pageNo != nil {
                map["PageNo"] = self.pageNo!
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
            if let value = dict["AccessDeniedDetail"] as? String {
                self.accessDeniedDetail = value
            }
            if let value = dict["Code"] as? String {
                self.code = value
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [OutboundQueryRecordListResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = OutboundQueryRecordListResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["HttpStatusCode"] as? Int32 {
                self.httpStatusCode = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["Msg"] as? String {
                self.msg = value
            }
            if let value = dict["PageInfo"] as? [String: Any?] {
                var model = OutboundQueryRecordListResponseBody.Data.PageInfo()
                model.fromMap(value)
                self.pageInfo = model
            }
            if let value = dict["PageNo"] as? Int32 {
                self.pageNo = value
            }
            if let value = dict["PageSize"] as? Int32 {
                self.pageSize = value
            }
            if let value = dict["RequestId"] as? String {
                self.requestId = value
            }
            if let value = dict["Total"] as? Int32 {
                self.total = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: OutboundQueryRecordListResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = OutboundQueryRecordListResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class OutboundQueryRecordListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: OutboundQueryRecordListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = OutboundQueryRecordListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VisitDetailRequest : Tea.TeaModel {
    public var visitId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.visitId != nil {
            map["VisitId"] = self.visitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["VisitId"] as? Int64 {
            self.visitId = value
        }
    }
}

public class VisitDetailResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class NoteList : Tea.TeaModel {
            public var bizProgress: String?

            public var contacts: String?

            public var noteId: String?

            public var noteTime: String?

            public var phoneNumber: String?

            public var pushPlan: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.bizProgress != nil {
                    map["BizProgress"] = self.bizProgress!
                }
                if self.contacts != nil {
                    map["Contacts"] = self.contacts!
                }
                if self.noteId != nil {
                    map["NoteId"] = self.noteId!
                }
                if self.noteTime != nil {
                    map["NoteTime"] = self.noteTime!
                }
                if self.phoneNumber != nil {
                    map["PhoneNumber"] = self.phoneNumber!
                }
                if self.pushPlan != nil {
                    map["PushPlan"] = self.pushPlan!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BizProgress"] as? String {
                    self.bizProgress = value
                }
                if let value = dict["Contacts"] as? String {
                    self.contacts = value
                }
                if let value = dict["NoteId"] as? String {
                    self.noteId = value
                }
                if let value = dict["NoteTime"] as? String {
                    self.noteTime = value
                }
                if let value = dict["PhoneNumber"] as? String {
                    self.phoneNumber = value
                }
                if let value = dict["PushPlan"] as? String {
                    self.pushPlan = value
                }
            }
        }
        public var checkInTime: String?

        public var creatorId: Int64?

        public var creatorName: String?

        public var customerAccount: String?

        public var customerName: String?

        public var customerUid: Int64?

        public var noteList: [VisitDetailResponseBody.Data.NoteList]?

        public var partnerUid: Int64?

        public var status: Int32?

        public var visitAddress: String?

        public var visitDate: String?

        public var visitId: Int64?

        public var visitTitle: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.checkInTime != nil {
                map["CheckInTime"] = self.checkInTime!
            }
            if self.creatorId != nil {
                map["CreatorId"] = self.creatorId!
            }
            if self.creatorName != nil {
                map["CreatorName"] = self.creatorName!
            }
            if self.customerAccount != nil {
                map["CustomerAccount"] = self.customerAccount!
            }
            if self.customerName != nil {
                map["CustomerName"] = self.customerName!
            }
            if self.customerUid != nil {
                map["CustomerUid"] = self.customerUid!
            }
            if self.noteList != nil {
                var tmp : [Any] = []
                for k in self.noteList! {
                    tmp.append(k.toMap())
                }
                map["NoteList"] = tmp
            }
            if self.partnerUid != nil {
                map["PartnerUid"] = self.partnerUid!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.visitAddress != nil {
                map["VisitAddress"] = self.visitAddress!
            }
            if self.visitDate != nil {
                map["VisitDate"] = self.visitDate!
            }
            if self.visitId != nil {
                map["VisitId"] = self.visitId!
            }
            if self.visitTitle != nil {
                map["VisitTitle"] = self.visitTitle!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CheckInTime"] as? String {
                self.checkInTime = value
            }
            if let value = dict["CreatorId"] as? Int64 {
                self.creatorId = value
            }
            if let value = dict["CreatorName"] as? String {
                self.creatorName = value
            }
            if let value = dict["CustomerAccount"] as? String {
                self.customerAccount = value
            }
            if let value = dict["CustomerName"] as? String {
                self.customerName = value
            }
            if let value = dict["CustomerUid"] as? Int64 {
                self.customerUid = value
            }
            if let value = dict["NoteList"] as? [Any?] {
                var tmp : [VisitDetailResponseBody.Data.NoteList] = []
                for v in value {
                    if v != nil {
                        var model = VisitDetailResponseBody.Data.NoteList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.noteList = tmp
            }
            if let value = dict["PartnerUid"] as? Int64 {
                self.partnerUid = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
            if let value = dict["VisitAddress"] as? String {
                self.visitAddress = value
            }
            if let value = dict["VisitDate"] as? String {
                self.visitDate = value
            }
            if let value = dict["VisitId"] as? Int64 {
                self.visitId = value
            }
            if let value = dict["VisitTitle"] as? String {
                self.visitTitle = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: VisitDetailResponseBody.Data?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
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
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = VisitDetailResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class VisitDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VisitDetailResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VisitDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class VisitListRequest : Tea.TeaModel {
    public var creatorName: String?

    public var customerName: String?

    public var customerUid: Int64?

    public var pageNum: Int32?

    public var pageSize: Int32?

    public var status: Int32?

    public var visitBeginDate: String?

    public var visitEndDate: String?

    public var visitId: Int64?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.creatorName != nil {
            map["CreatorName"] = self.creatorName!
        }
        if self.customerName != nil {
            map["CustomerName"] = self.customerName!
        }
        if self.customerUid != nil {
            map["CustomerUid"] = self.customerUid!
        }
        if self.pageNum != nil {
            map["PageNum"] = self.pageNum!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.visitBeginDate != nil {
            map["VisitBeginDate"] = self.visitBeginDate!
        }
        if self.visitEndDate != nil {
            map["VisitEndDate"] = self.visitEndDate!
        }
        if self.visitId != nil {
            map["VisitId"] = self.visitId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CreatorName"] as? String {
            self.creatorName = value
        }
        if let value = dict["CustomerName"] as? String {
            self.customerName = value
        }
        if let value = dict["CustomerUid"] as? Int64 {
            self.customerUid = value
        }
        if let value = dict["PageNum"] as? Int32 {
            self.pageNum = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["Status"] as? Int32 {
            self.status = value
        }
        if let value = dict["VisitBeginDate"] as? String {
            self.visitBeginDate = value
        }
        if let value = dict["VisitEndDate"] as? String {
            self.visitEndDate = value
        }
        if let value = dict["VisitId"] as? Int64 {
            self.visitId = value
        }
    }
}

public class VisitListResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var checkInTime: String?

        public var creatorId: Int64?

        public var creatorName: String?

        public var customerAccount: String?

        public var customerName: String?

        public var customerUid: Int64?

        public var evolveId: Int64?

        public var evolveTime: String?

        public var partnerUid: Int64?

        public var status: Int32?

        public var visitAddress: String?

        public var visitDate: String?

        public var visitId: Int64?

        public var visitTitle: String?

        public var visitType: Int32?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.checkInTime != nil {
                map["CheckInTime"] = self.checkInTime!
            }
            if self.creatorId != nil {
                map["CreatorId"] = self.creatorId!
            }
            if self.creatorName != nil {
                map["CreatorName"] = self.creatorName!
            }
            if self.customerAccount != nil {
                map["CustomerAccount"] = self.customerAccount!
            }
            if self.customerName != nil {
                map["CustomerName"] = self.customerName!
            }
            if self.customerUid != nil {
                map["CustomerUid"] = self.customerUid!
            }
            if self.evolveId != nil {
                map["EvolveId"] = self.evolveId!
            }
            if self.evolveTime != nil {
                map["EvolveTime"] = self.evolveTime!
            }
            if self.partnerUid != nil {
                map["PartnerUid"] = self.partnerUid!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.visitAddress != nil {
                map["VisitAddress"] = self.visitAddress!
            }
            if self.visitDate != nil {
                map["VisitDate"] = self.visitDate!
            }
            if self.visitId != nil {
                map["VisitId"] = self.visitId!
            }
            if self.visitTitle != nil {
                map["VisitTitle"] = self.visitTitle!
            }
            if self.visitType != nil {
                map["VisitType"] = self.visitType!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CheckInTime"] as? String {
                self.checkInTime = value
            }
            if let value = dict["CreatorId"] as? Int64 {
                self.creatorId = value
            }
            if let value = dict["CreatorName"] as? String {
                self.creatorName = value
            }
            if let value = dict["CustomerAccount"] as? String {
                self.customerAccount = value
            }
            if let value = dict["CustomerName"] as? String {
                self.customerName = value
            }
            if let value = dict["CustomerUid"] as? Int64 {
                self.customerUid = value
            }
            if let value = dict["EvolveId"] as? Int64 {
                self.evolveId = value
            }
            if let value = dict["EvolveTime"] as? String {
                self.evolveTime = value
            }
            if let value = dict["PartnerUid"] as? Int64 {
                self.partnerUid = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
            if let value = dict["VisitAddress"] as? String {
                self.visitAddress = value
            }
            if let value = dict["VisitDate"] as? String {
                self.visitDate = value
            }
            if let value = dict["VisitId"] as? Int64 {
                self.visitId = value
            }
            if let value = dict["VisitTitle"] as? String {
                self.visitTitle = value
            }
            if let value = dict["VisitType"] as? Int32 {
                self.visitType = value
            }
        }
    }
    public var accessDeniedDetail: String?

    public var code: String?

    public var data: [VisitListResponseBody.Data]?

    public var httpStatusCode: Int32?

    public var message: String?

    public var msg: String?

    public var pageNo: Int32?

    public var pageSize: Int32?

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
        if self.accessDeniedDetail != nil {
            map["AccessDeniedDetail"] = self.accessDeniedDetail!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.data != nil {
            var tmp : [Any] = []
            for k in self.data! {
                tmp.append(k.toMap())
            }
            map["Data"] = tmp
        }
        if self.httpStatusCode != nil {
            map["HttpStatusCode"] = self.httpStatusCode!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.msg != nil {
            map["Msg"] = self.msg!
        }
        if self.pageNo != nil {
            map["PageNo"] = self.pageNo!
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
        if let value = dict["AccessDeniedDetail"] as? String {
            self.accessDeniedDetail = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [VisitListResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = VisitListResponseBody.Data()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.data = tmp
        }
        if let value = dict["HttpStatusCode"] as? Int32 {
            self.httpStatusCode = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Msg"] as? String {
            self.msg = value
        }
        if let value = dict["PageNo"] as? Int32 {
            self.pageNo = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Total"] as? Int32 {
            self.total = value
        }
    }
}

public class VisitListResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: VisitListResponseBody?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.body?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.headers != nil {
            map["headers"] = self.headers!
        }
        if self.statusCode != nil {
            map["statusCode"] = self.statusCode!
        }
        if self.body != nil {
            map["body"] = self.body?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["headers"] as? [String: String] {
            self.headers = value
        }
        if let value = dict["statusCode"] as? Int32 {
            self.statusCode = value
        }
        if let value = dict["body"] as? [String: Any?] {
            var model = VisitListResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
