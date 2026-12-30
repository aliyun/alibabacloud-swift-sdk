import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class CheckCodeRequest : Tea.TeaModel {
    public var aliuid: Int64?

    public var code: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aliuid != nil {
            map["aliuid"] = self.aliuid!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["aliuid"] as? Int64 {
            self.aliuid = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
    }
}

public class CheckCodeResponseBody : Tea.TeaModel {
    public var activityCode: String?

    public var code: String?

    public var effectiveTime: String?

    public var expireTime: String?

    public var id: Int32?

    public var msg: String?

    public var niche: Int32?

    public var ownerHid: Int64?

    public var ownerId: Int64?

    public var promotionCode: String?

    public var restrictAllUser: Int32?

    public var restrictSingleUser: Int32?

    public var suitableCrow: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activityCode != nil {
            map["activityCode"] = self.activityCode!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.effectiveTime != nil {
            map["effectiveTime"] = self.effectiveTime!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        if self.niche != nil {
            map["niche"] = self.niche!
        }
        if self.ownerHid != nil {
            map["ownerHid"] = self.ownerHid!
        }
        if self.ownerId != nil {
            map["ownerId"] = self.ownerId!
        }
        if self.promotionCode != nil {
            map["promotionCode"] = self.promotionCode!
        }
        if self.restrictAllUser != nil {
            map["restrictAllUser"] = self.restrictAllUser!
        }
        if self.restrictSingleUser != nil {
            map["restrictSingleUser"] = self.restrictSingleUser!
        }
        if self.suitableCrow != nil {
            map["suitableCrow"] = self.suitableCrow!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["activityCode"] as? String {
            self.activityCode = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["effectiveTime"] as? String {
            self.effectiveTime = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["id"] as? Int32 {
            self.id = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["niche"] as? Int32 {
            self.niche = value
        }
        if let value = dict["ownerHid"] as? Int64 {
            self.ownerHid = value
        }
        if let value = dict["ownerId"] as? Int64 {
            self.ownerId = value
        }
        if let value = dict["promotionCode"] as? String {
            self.promotionCode = value
        }
        if let value = dict["restrictAllUser"] as? Int32 {
            self.restrictAllUser = value
        }
        if let value = dict["restrictSingleUser"] as? Int32 {
            self.restrictSingleUser = value
        }
        if let value = dict["suitableCrow"] as? Int32 {
            self.suitableCrow = value
        }
    }
}

public class CheckCodeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CheckCodeResponseBody?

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
            var model = CheckCodeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ClaimCodeRequest : Tea.TeaModel {
    public var aliuid: Int64?

    public var definitionCode: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aliuid != nil {
            map["aliuid"] = self.aliuid!
        }
        if self.definitionCode != nil {
            map["definitionCode"] = self.definitionCode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["aliuid"] as? Int64 {
            self.aliuid = value
        }
        if let value = dict["definitionCode"] as? String {
            self.definitionCode = value
        }
    }
}

public class ClaimCodeResponseBody : Tea.TeaModel {
    public var activityCode: String?

    public var code: String?

    public var effectiveTime: String?

    public var expireTime: String?

    public var id: Int32?

    public var msg: String?

    public var niche: Int32?

    public var ownerHid: Int64?

    public var ownerId: Int64?

    public var promotionCode: String?

    public var restrictAllUser: Int32?

    public var restrictSingleUser: Int32?

    public var suitableCrow: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activityCode != nil {
            map["activityCode"] = self.activityCode!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.effectiveTime != nil {
            map["effectiveTime"] = self.effectiveTime!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        if self.niche != nil {
            map["niche"] = self.niche!
        }
        if self.ownerHid != nil {
            map["ownerHid"] = self.ownerHid!
        }
        if self.ownerId != nil {
            map["ownerId"] = self.ownerId!
        }
        if self.promotionCode != nil {
            map["promotionCode"] = self.promotionCode!
        }
        if self.restrictAllUser != nil {
            map["restrictAllUser"] = self.restrictAllUser!
        }
        if self.restrictSingleUser != nil {
            map["restrictSingleUser"] = self.restrictSingleUser!
        }
        if self.suitableCrow != nil {
            map["suitableCrow"] = self.suitableCrow!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["activityCode"] as? String {
            self.activityCode = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["effectiveTime"] as? String {
            self.effectiveTime = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["id"] as? Int32 {
            self.id = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["niche"] as? Int32 {
            self.niche = value
        }
        if let value = dict["ownerHid"] as? Int64 {
            self.ownerHid = value
        }
        if let value = dict["ownerId"] as? Int64 {
            self.ownerId = value
        }
        if let value = dict["promotionCode"] as? String {
            self.promotionCode = value
        }
        if let value = dict["restrictAllUser"] as? Int32 {
            self.restrictAllUser = value
        }
        if let value = dict["restrictSingleUser"] as? Int32 {
            self.restrictSingleUser = value
        }
        if let value = dict["suitableCrow"] as? Int32 {
            self.suitableCrow = value
        }
    }
}

public class ClaimCodeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ClaimCodeResponseBody?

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
            var model = ClaimCodeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class FindCodeRequest : Tea.TeaModel {
    public var code: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
    }
}

public class FindCodeResponseBody : Tea.TeaModel {
    public var activityCode: String?

    public var code: String?

    public var effectiveTime: String?

    public var expireTime: String?

    public var id: Int32?

    public var msg: String?

    public var niche: Int32?

    public var ownerHid: Int64?

    public var ownerId: Int64?

    public var promotionCode: String?

    public var restrictAllUser: Int32?

    public var restrictSingleUser: Int32?

    public var suitableCrow: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activityCode != nil {
            map["activityCode"] = self.activityCode!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.effectiveTime != nil {
            map["effectiveTime"] = self.effectiveTime!
        }
        if self.expireTime != nil {
            map["expireTime"] = self.expireTime!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        if self.niche != nil {
            map["niche"] = self.niche!
        }
        if self.ownerHid != nil {
            map["ownerHid"] = self.ownerHid!
        }
        if self.ownerId != nil {
            map["ownerId"] = self.ownerId!
        }
        if self.promotionCode != nil {
            map["promotionCode"] = self.promotionCode!
        }
        if self.restrictAllUser != nil {
            map["restrictAllUser"] = self.restrictAllUser!
        }
        if self.restrictSingleUser != nil {
            map["restrictSingleUser"] = self.restrictSingleUser!
        }
        if self.suitableCrow != nil {
            map["suitableCrow"] = self.suitableCrow!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["activityCode"] as? String {
            self.activityCode = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["effectiveTime"] as? String {
            self.effectiveTime = value
        }
        if let value = dict["expireTime"] as? String {
            self.expireTime = value
        }
        if let value = dict["id"] as? Int32 {
            self.id = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["niche"] as? Int32 {
            self.niche = value
        }
        if let value = dict["ownerHid"] as? Int64 {
            self.ownerHid = value
        }
        if let value = dict["ownerId"] as? Int64 {
            self.ownerId = value
        }
        if let value = dict["promotionCode"] as? String {
            self.promotionCode = value
        }
        if let value = dict["restrictAllUser"] as? Int32 {
            self.restrictAllUser = value
        }
        if let value = dict["restrictSingleUser"] as? Int32 {
            self.restrictSingleUser = value
        }
        if let value = dict["suitableCrow"] as? Int32 {
            self.suitableCrow = value
        }
    }
}

public class FindCodeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: FindCodeResponseBody?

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
            var model = FindCodeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class FindLatestUserCodeRequest : Tea.TeaModel {
    public var aliuid: Int64?

    public var definitionCode: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.aliuid != nil {
            map["aliuid"] = self.aliuid!
        }
        if self.definitionCode != nil {
            map["definitionCode"] = self.definitionCode!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["aliuid"] as? Int64 {
            self.aliuid = value
        }
        if let value = dict["definitionCode"] as? String {
            self.definitionCode = value
        }
    }
}

public class FindLatestUserCodeResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class PromotionCode : Tea.TeaModel {
            public var activityCode: String?

            public var effectiveTime: String?

            public var expireTime: String?

            public var id: Int32?

            public var niche: Int32?

            public var ownerHid: Int64?

            public var ownerId: Int64?

            public var promotionCode: String?

            public var restrictAllUser: Int32?

            public var restrictSingleUser: Int32?

            public var suitableCrow: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.activityCode != nil {
                    map["activityCode"] = self.activityCode!
                }
                if self.effectiveTime != nil {
                    map["effectiveTime"] = self.effectiveTime!
                }
                if self.expireTime != nil {
                    map["expireTime"] = self.expireTime!
                }
                if self.id != nil {
                    map["id"] = self.id!
                }
                if self.niche != nil {
                    map["niche"] = self.niche!
                }
                if self.ownerHid != nil {
                    map["ownerHid"] = self.ownerHid!
                }
                if self.ownerId != nil {
                    map["ownerId"] = self.ownerId!
                }
                if self.promotionCode != nil {
                    map["promotionCode"] = self.promotionCode!
                }
                if self.restrictAllUser != nil {
                    map["restrictAllUser"] = self.restrictAllUser!
                }
                if self.restrictSingleUser != nil {
                    map["restrictSingleUser"] = self.restrictSingleUser!
                }
                if self.suitableCrow != nil {
                    map["suitableCrow"] = self.suitableCrow!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["activityCode"] as? String {
                    self.activityCode = value
                }
                if let value = dict["effectiveTime"] as? String {
                    self.effectiveTime = value
                }
                if let value = dict["expireTime"] as? String {
                    self.expireTime = value
                }
                if let value = dict["id"] as? Int32 {
                    self.id = value
                }
                if let value = dict["niche"] as? Int32 {
                    self.niche = value
                }
                if let value = dict["ownerHid"] as? Int64 {
                    self.ownerHid = value
                }
                if let value = dict["ownerId"] as? Int64 {
                    self.ownerId = value
                }
                if let value = dict["promotionCode"] as? String {
                    self.promotionCode = value
                }
                if let value = dict["restrictAllUser"] as? Int32 {
                    self.restrictAllUser = value
                }
                if let value = dict["restrictSingleUser"] as? Int32 {
                    self.restrictSingleUser = value
                }
                if let value = dict["suitableCrow"] as? Int32 {
                    self.suitableCrow = value
                }
            }
        }
        public var promotionCode: [FindLatestUserCodeResponseBody.Data.PromotionCode]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.promotionCode != nil {
                var tmp : [Any] = []
                for k in self.promotionCode! {
                    tmp.append(k.toMap())
                }
                map["PromotionCode"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["PromotionCode"] as? [Any?] {
                var tmp : [FindLatestUserCodeResponseBody.Data.PromotionCode] = []
                for v in value {
                    if v != nil {
                        var model = FindLatestUserCodeResponseBody.Data.PromotionCode()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.promotionCode = tmp
            }
        }
    }
    public var code: String?

    public var data: FindLatestUserCodeResponseBody.Data?

    public var msg: String?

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
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? [String: Any?] {
            var model = FindLatestUserCodeResponseBody.Data()
            model.fromMap(value)
            self.data = model
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
    }
}

public class FindLatestUserCodeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: FindLatestUserCodeResponseBody?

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
            var model = FindLatestUserCodeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetClickDetailRequest : Tea.TeaModel {
    public var channel: String?

    public var needToDecrypt: Bool?

    public override init() {
        super.init()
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
            map["channel"] = self.channel!
        }
        if self.needToDecrypt != nil {
            map["needToDecrypt"] = self.needToDecrypt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["needToDecrypt"] as? Bool {
            self.needToDecrypt = value
        }
    }
}

public class GetClickDetailResponseBody : Tea.TeaModel {
    public var clickKey: String?

    public var clickType: Int32?

    public var clickUrl: String?

    public var code: String?

    public var eventName: String?

    public var id: Int32?

    public var media: String?

    public var mediaType: String?

    public var msg: String?

    public var niche: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clickKey != nil {
            map["clickKey"] = self.clickKey!
        }
        if self.clickType != nil {
            map["clickType"] = self.clickType!
        }
        if self.clickUrl != nil {
            map["clickUrl"] = self.clickUrl!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.eventName != nil {
            map["eventName"] = self.eventName!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.media != nil {
            map["media"] = self.media!
        }
        if self.mediaType != nil {
            map["mediaType"] = self.mediaType!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        if self.niche != nil {
            map["niche"] = self.niche!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clickKey"] as? String {
            self.clickKey = value
        }
        if let value = dict["clickType"] as? Int32 {
            self.clickType = value
        }
        if let value = dict["clickUrl"] as? String {
            self.clickUrl = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["eventName"] as? String {
            self.eventName = value
        }
        if let value = dict["id"] as? Int32 {
            self.id = value
        }
        if let value = dict["media"] as? String {
            self.media = value
        }
        if let value = dict["mediaType"] as? String {
            self.mediaType = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["niche"] as? String {
            self.niche = value
        }
    }
}

public class GetClickDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetClickDetailResponseBody?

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
            var model = GetClickDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetPromotionClickDetailRequest : Tea.TeaModel {
    public var channel: String?

    public var needToDecrypt: String?

    public override init() {
        super.init()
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
            map["channel"] = self.channel!
        }
        if self.needToDecrypt != nil {
            map["needToDecrypt"] = self.needToDecrypt!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["channel"] as? String {
            self.channel = value
        }
        if let value = dict["needToDecrypt"] as? String {
            self.needToDecrypt = value
        }
    }
}

public class GetPromotionClickDetailResponseBody : Tea.TeaModel {
    public var clickKey: Int32?

    public var clickType: Int32?

    public var clickUrl: String?

    public var code: String?

    public var eventName: String?

    public var id: Int32?

    public var media: String?

    public var mediaType: String?

    public var msg: String?

    public var niche: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clickKey != nil {
            map["clickKey"] = self.clickKey!
        }
        if self.clickType != nil {
            map["clickType"] = self.clickType!
        }
        if self.clickUrl != nil {
            map["clickUrl"] = self.clickUrl!
        }
        if self.code != nil {
            map["code"] = self.code!
        }
        if self.eventName != nil {
            map["eventName"] = self.eventName!
        }
        if self.id != nil {
            map["id"] = self.id!
        }
        if self.media != nil {
            map["media"] = self.media!
        }
        if self.mediaType != nil {
            map["mediaType"] = self.mediaType!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        if self.niche != nil {
            map["niche"] = self.niche!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["clickKey"] as? Int32 {
            self.clickKey = value
        }
        if let value = dict["clickType"] as? Int32 {
            self.clickType = value
        }
        if let value = dict["clickUrl"] as? String {
            self.clickUrl = value
        }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["eventName"] as? String {
            self.eventName = value
        }
        if let value = dict["id"] as? Int32 {
            self.id = value
        }
        if let value = dict["media"] as? String {
            self.media = value
        }
        if let value = dict["mediaType"] as? String {
            self.mediaType = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
        if let value = dict["niche"] as? String {
            self.niche = value
        }
    }
}

public class GetPromotionClickDetailResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetPromotionClickDetailResponseBody?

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
            var model = GetPromotionClickDetailResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SaveCodeCommonUseLogRequest : Tea.TeaModel {
    public var codeId: Int64?

    public var memo: String?

    public var usedAliyunId: Int64?

    public var usedScene: String?

    public var usedTime: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.codeId != nil {
            map["codeId"] = self.codeId!
        }
        if self.memo != nil {
            map["memo"] = self.memo!
        }
        if self.usedAliyunId != nil {
            map["usedAliyunId"] = self.usedAliyunId!
        }
        if self.usedScene != nil {
            map["usedScene"] = self.usedScene!
        }
        if self.usedTime != nil {
            map["usedTime"] = self.usedTime!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["codeId"] as? Int64 {
            self.codeId = value
        }
        if let value = dict["memo"] as? String {
            self.memo = value
        }
        if let value = dict["usedAliyunId"] as? Int64 {
            self.usedAliyunId = value
        }
        if let value = dict["usedScene"] as? String {
            self.usedScene = value
        }
        if let value = dict["usedTime"] as? String {
            self.usedTime = value
        }
    }
}

public class SaveCodeCommonUseLogResponseBody : Tea.TeaModel {
    public var code: String?

    public var data: Bool?

    public var msg: String?

    public override init() {
        super.init()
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
        if self.data != nil {
            map["data"] = self.data!
        }
        if self.msg != nil {
            map["msg"] = self.msg!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["code"] as? String {
            self.code = value
        }
        if let value = dict["data"] as? Bool {
            self.data = value
        }
        if let value = dict["msg"] as? String {
            self.msg = value
        }
    }
}

public class SaveCodeCommonUseLogResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SaveCodeCommonUseLogResponseBody?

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
            var model = SaveCodeCommonUseLogResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
