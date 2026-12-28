import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class GetSddpVersionRequest : Tea.TeaModel {
    public var clientToken: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
    }
}

public class GetSddpVersionResponseBody : Tea.TeaModel {
    public var content: Int32?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? Int32 {
            self.content = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class GetSddpVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetSddpVersionResponseBody?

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
            var model = GetSddpVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpBatchCreateTasksRequest : Tea.TeaModel {
    public var bucketList: String?

    public var bucketRegionId: String?

    public var concurrency: Int32?

    public var incrementScan: Bool?

    public var instantlyScan: Bool?

    public var lang: String?

    public var scanPeriodConfig: String?

    public var unStructIdentifyRange: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketList != nil {
            map["BucketList"] = self.bucketList!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.concurrency != nil {
            map["Concurrency"] = self.concurrency!
        }
        if self.incrementScan != nil {
            map["IncrementScan"] = self.incrementScan!
        }
        if self.instantlyScan != nil {
            map["InstantlyScan"] = self.instantlyScan!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.scanPeriodConfig != nil {
            map["ScanPeriodConfig"] = self.scanPeriodConfig!
        }
        if self.unStructIdentifyRange != nil {
            map["UnStructIdentifyRange"] = self.unStructIdentifyRange!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketList"] as? String {
            self.bucketList = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Concurrency"] as? Int32 {
            self.concurrency = value
        }
        if let value = dict["IncrementScan"] as? Bool {
            self.incrementScan = value
        }
        if let value = dict["InstantlyScan"] as? Bool {
            self.instantlyScan = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["ScanPeriodConfig"] as? String {
            self.scanPeriodConfig = value
        }
        if let value = dict["UnStructIdentifyRange"] as? String {
            self.unStructIdentifyRange = value
        }
    }
}

public class SddpBatchCreateTasksResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var bucketName: String?

        public var code: String?

        public var message: String?

        public var success: Bool?

        public var taskId: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bucketName != nil {
                map["BucketName"] = self.bucketName!
            }
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.message != nil {
                map["Message"] = self.message!
            }
            if self.success != nil {
                map["Success"] = self.success!
            }
            if self.taskId != nil {
                map["TaskId"] = self.taskId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BucketName"] as? String {
                self.bucketName = value
            }
            if let value = dict["Code"] as? String {
                self.code = value
            }
            if let value = dict["Message"] as? String {
                self.message = value
            }
            if let value = dict["Success"] as? Bool {
                self.success = value
            }
            if let value = dict["TaskId"] as? Int64 {
                self.taskId = value
            }
        }
    }
    public var failedCount: Int32?

    public var items: [SddpBatchCreateTasksResponseBody.Items]?

    public var requestId: String?

    public var successCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.failedCount != nil {
            map["FailedCount"] = self.failedCount!
        }
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.successCount != nil {
            map["SuccessCount"] = self.successCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FailedCount"] as? Int32 {
            self.failedCount = value
        }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [SddpBatchCreateTasksResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = SddpBatchCreateTasksResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SuccessCount"] as? Int32 {
            self.successCount = value
        }
    }
}

public class SddpBatchCreateTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpBatchCreateTasksResponseBody?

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
            var model = SddpBatchCreateTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpCheckServiceLinkedRoleRequest : Tea.TeaModel {
    public var lang: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpCheckServiceLinkedRoleResponseBody : Tea.TeaModel {
    public var exists: Bool?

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
        if self.exists != nil {
            map["Exists"] = self.exists!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Exists"] as? Bool {
            self.exists = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpCheckServiceLinkedRoleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpCheckServiceLinkedRoleResponseBody?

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
            var model = SddpCheckServiceLinkedRoleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpCreateServiceLinkedRoleRequest : Tea.TeaModel {
    public var lang: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpCreateServiceLinkedRoleResponseBody : Tea.TeaModel {
    public var hasPermission: Bool?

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
        if self.hasPermission != nil {
            map["HasPermission"] = self.hasPermission!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["HasPermission"] as? Bool {
            self.hasPermission = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpCreateServiceLinkedRoleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpCreateServiceLinkedRoleResponseBody?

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
            var model = SddpCreateServiceLinkedRoleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpCreateTaskRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var concurrency: Int32?

    public var incrementScan: Bool?

    public var instantlyScan: Bool?

    public var lang: String?

    public var scanPeriodConfig: String?

    public var unStructIdentifyRange: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.concurrency != nil {
            map["Concurrency"] = self.concurrency!
        }
        if self.incrementScan != nil {
            map["IncrementScan"] = self.incrementScan!
        }
        if self.instantlyScan != nil {
            map["InstantlyScan"] = self.instantlyScan!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.scanPeriodConfig != nil {
            map["ScanPeriodConfig"] = self.scanPeriodConfig!
        }
        if self.unStructIdentifyRange != nil {
            map["UnStructIdentifyRange"] = self.unStructIdentifyRange!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Concurrency"] as? Int32 {
            self.concurrency = value
        }
        if let value = dict["IncrementScan"] as? Bool {
            self.incrementScan = value
        }
        if let value = dict["InstantlyScan"] as? Bool {
            self.instantlyScan = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["ScanPeriodConfig"] as? String {
            self.scanPeriodConfig = value
        }
        if let value = dict["UnStructIdentifyRange"] as? String {
            self.unStructIdentifyRange = value
        }
    }
}

public class SddpCreateTaskResponseBody : Tea.TeaModel {
    public var content: Int64?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? Int64 {
            self.content = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpCreateTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpCreateTaskResponseBody?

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
            var model = SddpCreateTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpDeleteTaskRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var id: Int64?

    public var lang: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpDeleteTaskResponseBody : Tea.TeaModel {
    public var deleted: Bool?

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
        if self.deleted != nil {
            map["Deleted"] = self.deleted!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Deleted"] as? Bool {
            self.deleted = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpDeleteTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpDeleteTaskResponseBody?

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
            var model = SddpDeleteTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpDetectOssObjectRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var lang: String?

    public var objectKey: String?

    public var resultId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.objectKey != nil {
            map["ObjectKey"] = self.objectKey!
        }
        if self.resultId != nil {
            map["ResultId"] = self.resultId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["ObjectKey"] as? String {
            self.objectKey = value
        }
        if let value = dict["ResultId"] as? String {
            self.resultId = value
        }
    }
}

public class SddpDetectOssObjectResponseBody : Tea.TeaModel {
    public class Result : Tea.TeaModel {
        public class SensitiveData : Tea.TeaModel {
            public var category: String?

            public var count: Int64?

            public var data: [String]?

            public var description_: String?

            public var id: Int64?

            public var sensitiveLevel: Int64?

            public override init() {
                super.init()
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
                if self.count != nil {
                    map["Count"] = self.count!
                }
                if self.data != nil {
                    map["Data"] = self.data!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.sensitiveLevel != nil {
                    map["SensitiveLevel"] = self.sensitiveLevel!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Category"] as? String {
                    self.category = value
                }
                if let value = dict["Count"] as? Int64 {
                    self.count = value
                }
                if let value = dict["Data"] as? [String] {
                    self.data = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["SensitiveLevel"] as? Int64 {
                    self.sensitiveLevel = value
                }
            }
        }
        public var bucketName: String?

        public var category: Int64?

        public var fileCategoryCode: Int64?

        public var fileMd5: String?

        public var isSensitive: Bool?

        public var mimeType: String?

        public var objectKey: String?

        public var riskLevelId: Int64?

        public var ruleCount: Int32?

        public var sensitiveCount: Int32?

        public var sensitiveData: [SddpDetectOssObjectResponseBody.Result.SensitiveData]?

        public var size: Int64?

        public var templateId: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bucketName != nil {
                map["BucketName"] = self.bucketName!
            }
            if self.category != nil {
                map["Category"] = self.category!
            }
            if self.fileCategoryCode != nil {
                map["FileCategoryCode"] = self.fileCategoryCode!
            }
            if self.fileMd5 != nil {
                map["FileMd5"] = self.fileMd5!
            }
            if self.isSensitive != nil {
                map["IsSensitive"] = self.isSensitive!
            }
            if self.mimeType != nil {
                map["MimeType"] = self.mimeType!
            }
            if self.objectKey != nil {
                map["ObjectKey"] = self.objectKey!
            }
            if self.riskLevelId != nil {
                map["RiskLevelId"] = self.riskLevelId!
            }
            if self.ruleCount != nil {
                map["RuleCount"] = self.ruleCount!
            }
            if self.sensitiveCount != nil {
                map["SensitiveCount"] = self.sensitiveCount!
            }
            if self.sensitiveData != nil {
                var tmp : [Any] = []
                for k in self.sensitiveData! {
                    tmp.append(k.toMap())
                }
                map["SensitiveData"] = tmp
            }
            if self.size != nil {
                map["Size"] = self.size!
            }
            if self.templateId != nil {
                map["TemplateId"] = self.templateId!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BucketName"] as? String {
                self.bucketName = value
            }
            if let value = dict["Category"] as? Int64 {
                self.category = value
            }
            if let value = dict["FileCategoryCode"] as? Int64 {
                self.fileCategoryCode = value
            }
            if let value = dict["FileMd5"] as? String {
                self.fileMd5 = value
            }
            if let value = dict["IsSensitive"] as? Bool {
                self.isSensitive = value
            }
            if let value = dict["MimeType"] as? String {
                self.mimeType = value
            }
            if let value = dict["ObjectKey"] as? String {
                self.objectKey = value
            }
            if let value = dict["RiskLevelId"] as? Int64 {
                self.riskLevelId = value
            }
            if let value = dict["RuleCount"] as? Int32 {
                self.ruleCount = value
            }
            if let value = dict["SensitiveCount"] as? Int32 {
                self.sensitiveCount = value
            }
            if let value = dict["SensitiveData"] as? [Any?] {
                var tmp : [SddpDetectOssObjectResponseBody.Result.SensitiveData] = []
                for v in value {
                    if v != nil {
                        var model = SddpDetectOssObjectResponseBody.Result.SensitiveData()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.sensitiveData = tmp
            }
            if let value = dict["Size"] as? Int64 {
                self.size = value
            }
            if let value = dict["TemplateId"] as? Int64 {
                self.templateId = value
            }
        }
    }
    public var errorMessage: String?

    public var requestId: String?

    public var result: SddpDetectOssObjectResponseBody.Result?

    public var resultId: String?

    public var state: String?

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
        if self.errorMessage != nil {
            map["ErrorMessage"] = self.errorMessage!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.result != nil {
            map["Result"] = self.result?.toMap()
        }
        if self.resultId != nil {
            map["ResultId"] = self.resultId!
        }
        if self.state != nil {
            map["State"] = self.state!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ErrorMessage"] as? String {
            self.errorMessage = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Result"] as? [String: Any?] {
            var model = SddpDetectOssObjectResponseBody.Result()
            model.fromMap(value)
            self.result = model
        }
        if let value = dict["ResultId"] as? String {
            self.resultId = value
        }
        if let value = dict["State"] as? String {
            self.state = value
        }
    }
}

public class SddpDetectOssObjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpDetectOssObjectResponseBody?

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
            var model = SddpDetectOssObjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpGetBucketInfoRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var lang: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpGetBucketInfoResponseBody : Tea.TeaModel {
    public var bucketName: String?

    public var regionId: String?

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
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpGetBucketInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpGetBucketInfoResponseBody?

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
            var model = SddpGetBucketInfoResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpGetBucketStatisticsRequest : Tea.TeaModel {
    public var asyncQuery: Bool?

    public var bucketName: String?

    public var bucketRegionId: String?

    public var lang: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.asyncQuery != nil {
            map["AsyncQuery"] = self.asyncQuery!
        }
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AsyncQuery"] as? Bool {
            self.asyncQuery = value
        }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpGetBucketStatisticsResponseBody : Tea.TeaModel {
    public class RuleList : Tea.TeaModel {
        public var count: Int64?

        public var id: Int64?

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
            if self.count != nil {
                map["Count"] = self.count!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Count"] as? Int64 {
                self.count = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
        }
    }
    public class Stat : Tea.TeaModel {
        public class ModelTagStat : Tea.TeaModel {
            public var count: Int64?

            public var id: Int64?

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
                if self.count != nil {
                    map["Count"] = self.count!
                }
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Count"] as? Int64 {
                    self.count = value
                }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
            }
        }
        public class SensitiveIdentifyStat : Tea.TeaModel {
            public var identifiedCount: Int64?

            public var sensitiveCount: Int64?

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
                if self.identifiedCount != nil {
                    map["IdentifiedCount"] = self.identifiedCount!
                }
                if self.sensitiveCount != nil {
                    map["SensitiveCount"] = self.sensitiveCount!
                }
                if self.total != nil {
                    map["Total"] = self.total!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["IdentifiedCount"] as? Int64 {
                    self.identifiedCount = value
                }
                if let value = dict["SensitiveCount"] as? Int64 {
                    self.sensitiveCount = value
                }
                if let value = dict["Total"] as? Int64 {
                    self.total = value
                }
            }
        }
        public var modelTagStat: [SddpGetBucketStatisticsResponseBody.Stat.ModelTagStat]?

        public var sensitiveIdentifyStat: SddpGetBucketStatisticsResponseBody.Stat.SensitiveIdentifyStat?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.sensitiveIdentifyStat?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.modelTagStat != nil {
                var tmp : [Any] = []
                for k in self.modelTagStat! {
                    tmp.append(k.toMap())
                }
                map["ModelTagStat"] = tmp
            }
            if self.sensitiveIdentifyStat != nil {
                map["SensitiveIdentifyStat"] = self.sensitiveIdentifyStat?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ModelTagStat"] as? [Any?] {
                var tmp : [SddpGetBucketStatisticsResponseBody.Stat.ModelTagStat] = []
                for v in value {
                    if v != nil {
                        var model = SddpGetBucketStatisticsResponseBody.Stat.ModelTagStat()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.modelTagStat = tmp
            }
            if let value = dict["SensitiveIdentifyStat"] as? [String: Any?] {
                var model = SddpGetBucketStatisticsResponseBody.Stat.SensitiveIdentifyStat()
                model.fromMap(value)
                self.sensitiveIdentifyStat = model
            }
        }
    }
    public var requestId: String?

    public var ruleList: [SddpGetBucketStatisticsResponseBody.RuleList]?

    public var stat: SddpGetBucketStatisticsResponseBody.Stat?

    public var syncStatus: String?

    public var usageStatistics: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.stat?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.ruleList != nil {
            var tmp : [Any] = []
            for k in self.ruleList! {
                tmp.append(k.toMap())
            }
            map["RuleList"] = tmp
        }
        if self.stat != nil {
            map["Stat"] = self.stat?.toMap()
        }
        if self.syncStatus != nil {
            map["SyncStatus"] = self.syncStatus!
        }
        if self.usageStatistics != nil {
            map["UsageStatistics"] = self.usageStatistics!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["RuleList"] as? [Any?] {
            var tmp : [SddpGetBucketStatisticsResponseBody.RuleList] = []
            for v in value {
                if v != nil {
                    var model = SddpGetBucketStatisticsResponseBody.RuleList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.ruleList = tmp
        }
        if let value = dict["Stat"] as? [String: Any?] {
            var model = SddpGetBucketStatisticsResponseBody.Stat()
            model.fromMap(value)
            self.stat = model
        }
        if let value = dict["SyncStatus"] as? String {
            self.syncStatus = value
        }
        if let value = dict["UsageStatistics"] as? String {
            self.usageStatistics = value
        }
    }
}

public class SddpGetBucketStatisticsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpGetBucketStatisticsResponseBody?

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
            var model = SddpGetBucketStatisticsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpGetDataDashboardRequest : Tea.TeaModel {
    public var asyncQuery: Bool?

    public var bucketName: String?

    public var bucketRegionId: String?

    public var lang: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.asyncQuery != nil {
            map["AsyncQuery"] = self.asyncQuery!
        }
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AsyncQuery"] as? Bool {
            self.asyncQuery = value
        }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpGetDataDashboardResponseBody : Tea.TeaModel {
    public class Content : Tea.TeaModel {
        public var content: String?

        public var itemKey: String?

        public override init() {
            super.init()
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
            if self.itemKey != nil {
                map["ItemKey"] = self.itemKey!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Content"] as? String {
                self.content = value
            }
            if let value = dict["ItemKey"] as? String {
                self.itemKey = value
            }
        }
    }
    public var content: [SddpGetDataDashboardResponseBody.Content]?

    public var requestId: String?

    public var syncStatus: String?

    public override init() {
        super.init()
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
            var tmp : [Any] = []
            for k in self.content! {
                tmp.append(k.toMap())
            }
            map["Content"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.syncStatus != nil {
            map["SyncStatus"] = self.syncStatus!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? [Any?] {
            var tmp : [SddpGetDataDashboardResponseBody.Content] = []
            for v in value {
                if v != nil {
                    var model = SddpGetDataDashboardResponseBody.Content()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.content = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SyncStatus"] as? String {
            self.syncStatus = value
        }
    }
}

public class SddpGetDataDashboardResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpGetDataDashboardResponseBody?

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
            var model = SddpGetDataDashboardResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpGetObjectRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var lang: String?

    public var objectName: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.objectName != nil {
            map["ObjectName"] = self.objectName!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["ObjectName"] as? String {
            self.objectName = value
        }
    }
}

public class SddpGetObjectResponseBody : Tea.TeaModel {
    public class OssObjectDetail : Tea.TeaModel {
        public class RuleList : Tea.TeaModel {
            public class ModelTags : Tea.TeaModel {
                public var id: Int64?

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
                    if self.id != nil {
                        map["Id"] = self.id!
                    }
                    if self.name != nil {
                        map["Name"] = self.name!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["Id"] as? Int64 {
                        self.id = value
                    }
                    if let value = dict["Name"] as? String {
                        self.name = value
                    }
                }
            }
            public var categoryName: String?

            public var count: Int64?

            public var modelTags: [SddpGetObjectResponseBody.OssObjectDetail.RuleList.ModelTags]?

            public var riskLevelId: Int64?

            public var ruleName: String?

            public var sampleList: [String]?

            public var sampleListString: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.categoryName != nil {
                    map["CategoryName"] = self.categoryName!
                }
                if self.count != nil {
                    map["Count"] = self.count!
                }
                if self.modelTags != nil {
                    var tmp : [Any] = []
                    for k in self.modelTags! {
                        tmp.append(k.toMap())
                    }
                    map["ModelTags"] = tmp
                }
                if self.riskLevelId != nil {
                    map["RiskLevelId"] = self.riskLevelId!
                }
                if self.ruleName != nil {
                    map["RuleName"] = self.ruleName!
                }
                if self.sampleList != nil {
                    map["SampleList"] = self.sampleList!
                }
                if self.sampleListString != nil {
                    map["SampleListString"] = self.sampleListString!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CategoryName"] as? String {
                    self.categoryName = value
                }
                if let value = dict["Count"] as? Int64 {
                    self.count = value
                }
                if let value = dict["ModelTags"] as? [Any?] {
                    var tmp : [SddpGetObjectResponseBody.OssObjectDetail.RuleList.ModelTags] = []
                    for v in value {
                        if v != nil {
                            var model = SddpGetObjectResponseBody.OssObjectDetail.RuleList.ModelTags()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.modelTags = tmp
                }
                if let value = dict["RiskLevelId"] as? Int64 {
                    self.riskLevelId = value
                }
                if let value = dict["RuleName"] as? String {
                    self.ruleName = value
                }
                if let value = dict["SampleList"] as? [String] {
                    self.sampleList = value
                }
                if let value = dict["SampleListString"] as? String {
                    self.sampleListString = value
                }
            }
        }
        public var ruleList: [SddpGetObjectResponseBody.OssObjectDetail.RuleList]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.ruleList != nil {
                var tmp : [Any] = []
                for k in self.ruleList! {
                    tmp.append(k.toMap())
                }
                map["RuleList"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["RuleList"] as? [Any?] {
                var tmp : [SddpGetObjectResponseBody.OssObjectDetail.RuleList] = []
                for v in value {
                    if v != nil {
                        var model = SddpGetObjectResponseBody.OssObjectDetail.RuleList()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.ruleList = tmp
            }
        }
    }
    public var ossObjectDetail: SddpGetObjectResponseBody.OssObjectDetail?

    public var requestId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.ossObjectDetail?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.ossObjectDetail != nil {
            map["OssObjectDetail"] = self.ossObjectDetail?.toMap()
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OssObjectDetail"] as? [String: Any?] {
            var model = SddpGetObjectResponseBody.OssObjectDetail()
            model.fromMap(value)
            self.ossObjectDetail = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpGetObjectResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpGetObjectResponseBody?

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
            var model = SddpGetObjectResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpGetTaskRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var id: Int64?

    public var lang: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpGetTaskResponseBody : Tea.TeaModel {
    public class TaskDetail : Tea.TeaModel {
        public var concurrency: Int32?

        public var gmtCreate: Int64?

        public var id: Int64?

        public var incrementScan: Bool?

        public var instanceId: String?

        public var instantlyScan: Bool?

        public var lastEndTime: Int64?

        public var lastFinishTime: Int64?

        public var lastStartTime: Int64?

        public var name: String?

        public var regionId: String?

        public var scanPeriodConfig: String?

        public var status: Int32?

        public var unStructIdentifyRange: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.concurrency != nil {
                map["Concurrency"] = self.concurrency!
            }
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.incrementScan != nil {
                map["IncrementScan"] = self.incrementScan!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instantlyScan != nil {
                map["InstantlyScan"] = self.instantlyScan!
            }
            if self.lastEndTime != nil {
                map["LastEndTime"] = self.lastEndTime!
            }
            if self.lastFinishTime != nil {
                map["LastFinishTime"] = self.lastFinishTime!
            }
            if self.lastStartTime != nil {
                map["LastStartTime"] = self.lastStartTime!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.scanPeriodConfig != nil {
                map["ScanPeriodConfig"] = self.scanPeriodConfig!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.unStructIdentifyRange != nil {
                map["UnStructIdentifyRange"] = self.unStructIdentifyRange!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Concurrency"] as? Int32 {
                self.concurrency = value
            }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["IncrementScan"] as? Bool {
                self.incrementScan = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstantlyScan"] as? Bool {
                self.instantlyScan = value
            }
            if let value = dict["LastEndTime"] as? Int64 {
                self.lastEndTime = value
            }
            if let value = dict["LastFinishTime"] as? Int64 {
                self.lastFinishTime = value
            }
            if let value = dict["LastStartTime"] as? Int64 {
                self.lastStartTime = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ScanPeriodConfig"] as? String {
                self.scanPeriodConfig = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
            if let value = dict["UnStructIdentifyRange"] as? String {
                self.unStructIdentifyRange = value
            }
        }
    }
    public var requestId: String?

    public var taskDetail: SddpGetTaskResponseBody.TaskDetail?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.taskDetail?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.taskDetail != nil {
            map["TaskDetail"] = self.taskDetail?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TaskDetail"] as? [String: Any?] {
            var model = SddpGetTaskResponseBody.TaskDetail()
            model.fromMap(value)
            self.taskDetail = model
        }
    }
}

public class SddpGetTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpGetTaskResponseBody?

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
            var model = SddpGetTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpGetTemplateRequest : Tea.TeaModel {
    public var lang: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpGetTemplateResponseBody : Tea.TeaModel {
    public class CategoryList : Tea.TeaModel {
        public var categoryType: Int32?

        public var confidence: String?

        public var description_: String?

        public var gmtModified: Int64?

        public var id: Int64?

        public var identificationRuleNames: String?

        public var llmStatus: Int32?

        public var name: String?

        public var parentCategoryId: Int64?

        public var riskLevelId: Int64?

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
            if self.categoryType != nil {
                map["CategoryType"] = self.categoryType!
            }
            if self.confidence != nil {
                map["Confidence"] = self.confidence!
            }
            if self.description_ != nil {
                map["Description"] = self.description_!
            }
            if self.gmtModified != nil {
                map["GmtModified"] = self.gmtModified!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.identificationRuleNames != nil {
                map["IdentificationRuleNames"] = self.identificationRuleNames!
            }
            if self.llmStatus != nil {
                map["LlmStatus"] = self.llmStatus!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.parentCategoryId != nil {
                map["ParentCategoryId"] = self.parentCategoryId!
            }
            if self.riskLevelId != nil {
                map["RiskLevelId"] = self.riskLevelId!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CategoryType"] as? Int32 {
                self.categoryType = value
            }
            if let value = dict["Confidence"] as? String {
                self.confidence = value
            }
            if let value = dict["Description"] as? String {
                self.description_ = value
            }
            if let value = dict["GmtModified"] as? Int64 {
                self.gmtModified = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["IdentificationRuleNames"] as? String {
                self.identificationRuleNames = value
            }
            if let value = dict["LlmStatus"] as? Int32 {
                self.llmStatus = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["ParentCategoryId"] as? Int64 {
                self.parentCategoryId = value
            }
            if let value = dict["RiskLevelId"] as? Int64 {
                self.riskLevelId = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
        }
    }
    public var categoryList: [SddpGetTemplateResponseBody.CategoryList]?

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
        if self.categoryList != nil {
            var tmp : [Any] = []
            for k in self.categoryList! {
                tmp.append(k.toMap())
            }
            map["CategoryList"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CategoryList"] as? [Any?] {
            var tmp : [SddpGetTemplateResponseBody.CategoryList] = []
            for v in value {
                if v != nil {
                    var model = SddpGetTemplateResponseBody.CategoryList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.categoryList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpGetTemplateResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpGetTemplateResponseBody?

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
            var model = SddpGetTemplateResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpListBucketStatusRequest : Tea.TeaModel {
    public var authStatus: Int32?

    public var bucketName: String?

    public var bucketRegionId: String?

    public var currentPage: Int32?

    public var lang: String?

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
        if self.authStatus != nil {
            map["AuthStatus"] = self.authStatus!
        }
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AuthStatus"] as? Int32 {
            self.authStatus = value
        }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class SddpListBucketStatusResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var authStatus: Int32?

        public var bucketName: String?

        public var regionId: String?

        public var storageSize: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.authStatus != nil {
                map["AuthStatus"] = self.authStatus!
            }
            if self.bucketName != nil {
                map["BucketName"] = self.bucketName!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.storageSize != nil {
                map["StorageSize"] = self.storageSize!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AuthStatus"] as? Int32 {
                self.authStatus = value
            }
            if let value = dict["BucketName"] as? String {
                self.bucketName = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["StorageSize"] as? Int64 {
                self.storageSize = value
            }
        }
    }
    public var currentPage: Int32?

    public var items: [SddpListBucketStatusResponseBody.Items]?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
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
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [SddpListBucketStatusResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = SddpListBucketStatusResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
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

public class SddpListBucketStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpListBucketStatusResponseBody?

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
            var model = SddpListBucketStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpListDashboardBucketsRequest : Tea.TeaModel {
    public var asyncQuery: Bool?

    public var bucketName: String?

    public var bucketRegionId: String?

    public var currentPage: Int32?

    public var lang: String?

    public var orderBy: String?

    public var pageSize: Int32?

    public var riskLevels: String?

    public var searchKey: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.asyncQuery != nil {
            map["AsyncQuery"] = self.asyncQuery!
        }
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.orderBy != nil {
            map["OrderBy"] = self.orderBy!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.riskLevels != nil {
            map["RiskLevels"] = self.riskLevels!
        }
        if self.searchKey != nil {
            map["SearchKey"] = self.searchKey!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AsyncQuery"] as? Bool {
            self.asyncQuery = value
        }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["OrderBy"] as? String {
            self.orderBy = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RiskLevels"] as? String {
            self.riskLevels = value
        }
        if let value = dict["SearchKey"] as? String {
            self.searchKey = value
        }
    }
}

public class SddpListDashboardBucketsResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public class ModelTags : Tea.TeaModel {
            public var id: Int64?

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
                if self.id != nil {
                    map["Id"] = self.id!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Id"] as? Int64 {
                    self.id = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
            }
        }
        public var countDetails: String?

        public var id: String?

        public var lastFinishTime: Int64?

        public var modelTags: [SddpListDashboardBucketsResponseBody.Items.ModelTags]?

        public var name: String?

        public var productCode: String?

        public var regionId: String?

        public var regionName: String?

        public var riskLevelId: Int64?

        public var sensitiveCount: Int64?

        public var templateId: Int64?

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
            if self.countDetails != nil {
                map["CountDetails"] = self.countDetails!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.lastFinishTime != nil {
                map["LastFinishTime"] = self.lastFinishTime!
            }
            if self.modelTags != nil {
                var tmp : [Any] = []
                for k in self.modelTags! {
                    tmp.append(k.toMap())
                }
                map["ModelTags"] = tmp
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.regionName != nil {
                map["RegionName"] = self.regionName!
            }
            if self.riskLevelId != nil {
                map["RiskLevelId"] = self.riskLevelId!
            }
            if self.sensitiveCount != nil {
                map["SensitiveCount"] = self.sensitiveCount!
            }
            if self.templateId != nil {
                map["TemplateId"] = self.templateId!
            }
            if self.totalCount != nil {
                map["TotalCount"] = self.totalCount!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["CountDetails"] as? String {
                self.countDetails = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["LastFinishTime"] as? Int64 {
                self.lastFinishTime = value
            }
            if let value = dict["ModelTags"] as? [Any?] {
                var tmp : [SddpListDashboardBucketsResponseBody.Items.ModelTags] = []
                for v in value {
                    if v != nil {
                        var model = SddpListDashboardBucketsResponseBody.Items.ModelTags()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.modelTags = tmp
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["RegionName"] as? String {
                self.regionName = value
            }
            if let value = dict["RiskLevelId"] as? Int64 {
                self.riskLevelId = value
            }
            if let value = dict["SensitiveCount"] as? Int64 {
                self.sensitiveCount = value
            }
            if let value = dict["TemplateId"] as? Int64 {
                self.templateId = value
            }
            if let value = dict["TotalCount"] as? Int64 {
                self.totalCount = value
            }
        }
    }
    public var currentPage: Int32?

    public var items: [SddpListDashboardBucketsResponseBody.Items]?

    public var pageSize: Int32?

    public var requestId: String?

    public var syncStatus: String?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.syncStatus != nil {
            map["SyncStatus"] = self.syncStatus!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [SddpListDashboardBucketsResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = SddpListDashboardBucketsResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SyncStatus"] as? String {
            self.syncStatus = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class SddpListDashboardBucketsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpListDashboardBucketsResponseBody?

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
            var model = SddpListDashboardBucketsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpListFileCategoriesRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var lang: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpListFileCategoriesResponseBody : Tea.TeaModel {
    public class FileCategoryList : Tea.TeaModel {
        public var code: Int64?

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
            if self.code != nil {
                map["Code"] = self.code!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Code"] as? Int64 {
                self.code = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
        }
    }
    public var fileCategoryList: [SddpListFileCategoriesResponseBody.FileCategoryList]?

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
        if self.fileCategoryList != nil {
            var tmp : [Any] = []
            for k in self.fileCategoryList! {
                tmp.append(k.toMap())
            }
            map["FileCategoryList"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FileCategoryList"] as? [Any?] {
            var tmp : [SddpListFileCategoriesResponseBody.FileCategoryList] = []
            for v in value {
                if v != nil {
                    var model = SddpListFileCategoriesResponseBody.FileCategoryList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.fileCategoryList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpListFileCategoriesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpListFileCategoriesResponseBody?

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
            var model = SddpListFileCategoriesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpListObjectsRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var currentPage: Int32?

    public var fileCategoryCode: Int64?

    public var lang: String?

    public var name: String?

    public var orderBy: String?

    public var pageSize: Int32?

    public var riskLevels: String?

    public var ruleIds: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.fileCategoryCode != nil {
            map["FileCategoryCode"] = self.fileCategoryCode!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.orderBy != nil {
            map["OrderBy"] = self.orderBy!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.riskLevels != nil {
            map["RiskLevels"] = self.riskLevels!
        }
        if self.ruleIds != nil {
            map["RuleIds"] = self.ruleIds!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["FileCategoryCode"] as? Int64 {
            self.fileCategoryCode = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["OrderBy"] as? String {
            self.orderBy = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RiskLevels"] as? String {
            self.riskLevels = value
        }
        if let value = dict["RuleIds"] as? String {
            self.ruleIds = value
        }
    }
}

public class SddpListObjectsResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var bucketName: String?

        public var fileCategoryCode: Int64?

        public var fileCategoryName: String?

        public var id: String?

        public var lastScanTime: Int64?

        public var name: String?

        public var regionId: String?

        public var riskLevelId: Int64?

        public var ruleCount: Int64?

        public var sensitiveCount: Int64?

        public var size: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bucketName != nil {
                map["BucketName"] = self.bucketName!
            }
            if self.fileCategoryCode != nil {
                map["FileCategoryCode"] = self.fileCategoryCode!
            }
            if self.fileCategoryName != nil {
                map["FileCategoryName"] = self.fileCategoryName!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.lastScanTime != nil {
                map["LastScanTime"] = self.lastScanTime!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.riskLevelId != nil {
                map["RiskLevelId"] = self.riskLevelId!
            }
            if self.ruleCount != nil {
                map["RuleCount"] = self.ruleCount!
            }
            if self.sensitiveCount != nil {
                map["SensitiveCount"] = self.sensitiveCount!
            }
            if self.size != nil {
                map["Size"] = self.size!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BucketName"] as? String {
                self.bucketName = value
            }
            if let value = dict["FileCategoryCode"] as? Int64 {
                self.fileCategoryCode = value
            }
            if let value = dict["FileCategoryName"] as? String {
                self.fileCategoryName = value
            }
            if let value = dict["Id"] as? String {
                self.id = value
            }
            if let value = dict["LastScanTime"] as? Int64 {
                self.lastScanTime = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["RiskLevelId"] as? Int64 {
                self.riskLevelId = value
            }
            if let value = dict["RuleCount"] as? Int64 {
                self.ruleCount = value
            }
            if let value = dict["SensitiveCount"] as? Int64 {
                self.sensitiveCount = value
            }
            if let value = dict["Size"] as? Int64 {
                self.size = value
            }
        }
    }
    public var currentPage: Int32?

    public var items: [SddpListObjectsResponseBody.Items]?

    public var pageSize: Int32?

    public var requestId: String?

    public var truncated: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.truncated != nil {
            map["Truncated"] = self.truncated!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [SddpListObjectsResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = SddpListObjectsResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Truncated"] as? Bool {
            self.truncated = value
        }
    }
}

public class SddpListObjectsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpListObjectsResponseBody?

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
            var model = SddpListObjectsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpListRegionRequest : Tea.TeaModel {
    public var lang: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpListRegionResponseBody : Tea.TeaModel {
    public class RegionList : Tea.TeaModel {
        public var bucketCount: Int64?

        public var regionId: String?

        public var regionName: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.bucketCount != nil {
                map["BucketCount"] = self.bucketCount!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.regionName != nil {
                map["RegionName"] = self.regionName!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BucketCount"] as? Int64 {
                self.bucketCount = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["RegionName"] as? String {
                self.regionName = value
            }
        }
    }
    public var regionList: [SddpListRegionResponseBody.RegionList]?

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
        if self.regionList != nil {
            var tmp : [Any] = []
            for k in self.regionList! {
                tmp.append(k.toMap())
            }
            map["RegionList"] = tmp
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionList"] as? [Any?] {
            var tmp : [SddpListRegionResponseBody.RegionList] = []
            for v in value {
                if v != nil {
                    var model = SddpListRegionResponseBody.RegionList()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.regionList = tmp
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpListRegionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpListRegionResponseBody?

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
            var model = SddpListRegionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpListTasksRequest : Tea.TeaModel {
    public var bucketRegionId: String?

    public var currentPage: Int32?

    public var lang: String?

    public var name: String?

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
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
    }
}

public class SddpListTasksResponseBody : Tea.TeaModel {
    public class Items : Tea.TeaModel {
        public var gmtCreate: Int64?

        public var id: Int64?

        public var incrementScan: Bool?

        public var instanceId: String?

        public var instantlyScan: Bool?

        public var lastEndTime: Int64?

        public var lastFinishTime: Int64?

        public var lastStartTime: Int64?

        public var name: String?

        public var regionId: String?

        public var scanPeriodConfig: String?

        public var status: Int32?

        public var unStructIdentifyRange: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.gmtCreate != nil {
                map["GmtCreate"] = self.gmtCreate!
            }
            if self.id != nil {
                map["Id"] = self.id!
            }
            if self.incrementScan != nil {
                map["IncrementScan"] = self.incrementScan!
            }
            if self.instanceId != nil {
                map["InstanceId"] = self.instanceId!
            }
            if self.instantlyScan != nil {
                map["InstantlyScan"] = self.instantlyScan!
            }
            if self.lastEndTime != nil {
                map["LastEndTime"] = self.lastEndTime!
            }
            if self.lastFinishTime != nil {
                map["LastFinishTime"] = self.lastFinishTime!
            }
            if self.lastStartTime != nil {
                map["LastStartTime"] = self.lastStartTime!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.scanPeriodConfig != nil {
                map["ScanPeriodConfig"] = self.scanPeriodConfig!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.unStructIdentifyRange != nil {
                map["UnStructIdentifyRange"] = self.unStructIdentifyRange!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GmtCreate"] as? Int64 {
                self.gmtCreate = value
            }
            if let value = dict["Id"] as? Int64 {
                self.id = value
            }
            if let value = dict["IncrementScan"] as? Bool {
                self.incrementScan = value
            }
            if let value = dict["InstanceId"] as? String {
                self.instanceId = value
            }
            if let value = dict["InstantlyScan"] as? Bool {
                self.instantlyScan = value
            }
            if let value = dict["LastEndTime"] as? Int64 {
                self.lastEndTime = value
            }
            if let value = dict["LastFinishTime"] as? Int64 {
                self.lastFinishTime = value
            }
            if let value = dict["LastStartTime"] as? Int64 {
                self.lastStartTime = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ScanPeriodConfig"] as? String {
                self.scanPeriodConfig = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
            if let value = dict["UnStructIdentifyRange"] as? String {
                self.unStructIdentifyRange = value
            }
        }
    }
    public var currentPage: Int32?

    public var items: [SddpListTasksResponseBody.Items]?

    public var pageSize: Int32?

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
        if self.currentPage != nil {
            map["CurrentPage"] = self.currentPage!
        }
        if self.items != nil {
            var tmp : [Any] = []
            for k in self.items! {
                tmp.append(k.toMap())
            }
            map["Items"] = tmp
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
        if let value = dict["CurrentPage"] as? Int32 {
            self.currentPage = value
        }
        if let value = dict["Items"] as? [Any?] {
            var tmp : [SddpListTasksResponseBody.Items] = []
            for v in value {
                if v != nil {
                    var model = SddpListTasksResponseBody.Items()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.items = tmp
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TotalCount"] as? Int64 {
            self.totalCount = value
        }
    }
}

public class SddpListTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpListTasksResponseBody?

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
            var model = SddpListTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpModifyTaskRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var concurrency: Int32?

    public var id: Int64?

    public var incrementScan: Bool?

    public var instantlyScan: Bool?

    public var lang: String?

    public var scanPeriodConfig: String?

    public var unStructIdentifyRange: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.concurrency != nil {
            map["Concurrency"] = self.concurrency!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.incrementScan != nil {
            map["IncrementScan"] = self.incrementScan!
        }
        if self.instantlyScan != nil {
            map["InstantlyScan"] = self.instantlyScan!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.scanPeriodConfig != nil {
            map["ScanPeriodConfig"] = self.scanPeriodConfig!
        }
        if self.unStructIdentifyRange != nil {
            map["UnStructIdentifyRange"] = self.unStructIdentifyRange!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Concurrency"] as? Int32 {
            self.concurrency = value
        }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["IncrementScan"] as? Bool {
            self.incrementScan = value
        }
        if let value = dict["InstantlyScan"] as? Bool {
            self.instantlyScan = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["ScanPeriodConfig"] as? String {
            self.scanPeriodConfig = value
        }
        if let value = dict["UnStructIdentifyRange"] as? String {
            self.unStructIdentifyRange = value
        }
    }
}

public class SddpModifyTaskResponseBody : Tea.TeaModel {
    public var content: Int64?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? Int64 {
            self.content = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpModifyTaskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpModifyTaskResponseBody?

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
            var model = SddpModifyTaskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpSyncAssetsRequest : Tea.TeaModel {
    public var lang: String?

    public override init() {
        super.init()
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
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
    }
}

public class SddpSyncAssetsResponseBody : Tea.TeaModel {
    public var accepted: Bool?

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
        if self.accepted != nil {
            map["Accepted"] = self.accepted!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Accepted"] as? Bool {
            self.accepted = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class SddpSyncAssetsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpSyncAssetsResponseBody?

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
            var model = SddpSyncAssetsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpUpdateTaskStatusRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketRegionId: String?

    public var id: Int64?

    public var lang: String?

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
        if self.bucketName != nil {
            map["BucketName"] = self.bucketName!
        }
        if self.bucketRegionId != nil {
            map["BucketRegionId"] = self.bucketRegionId!
        }
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketRegionId"] as? String {
            self.bucketRegionId = value
        }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["Status"] as? Int32 {
            self.status = value
        }
    }
}

public class SddpUpdateTaskStatusResponseBody : Tea.TeaModel {
    public var requestId: String?

    public var updated: Bool?

    public override init() {
        super.init()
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
        if self.updated != nil {
            map["Updated"] = self.updated!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Updated"] as? Bool {
            self.updated = value
        }
    }
}

public class SddpUpdateTaskStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpUpdateTaskStatusResponseBody?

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
            var model = SddpUpdateTaskStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SddpUpdateTemplateRuleStatusRequest : Tea.TeaModel {
    public var id: Int64?

    public var lang: String?

    public var llmStatus: Int32?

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
        if self.id != nil {
            map["Id"] = self.id!
        }
        if self.lang != nil {
            map["Lang"] = self.lang!
        }
        if self.llmStatus != nil {
            map["LlmStatus"] = self.llmStatus!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Id"] as? Int64 {
            self.id = value
        }
        if let value = dict["Lang"] as? String {
            self.lang = value
        }
        if let value = dict["LlmStatus"] as? Int32 {
            self.llmStatus = value
        }
        if let value = dict["Status"] as? Int32 {
            self.status = value
        }
    }
}

public class SddpUpdateTemplateRuleStatusResponseBody : Tea.TeaModel {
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

public class SddpUpdateTemplateRuleStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SddpUpdateTemplateRuleStatusResponseBody?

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
            var model = SddpUpdateTemplateRuleStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpgradeSddpVersionRequest : Tea.TeaModel {
    public var clientToken: String?

    public var ossVersion: Int32?

    public override init() {
        super.init()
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
        if self.ossVersion != nil {
            map["OssVersion"] = self.ossVersion!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientToken"] as? String {
            self.clientToken = value
        }
        if let value = dict["OssVersion"] as? Int32 {
            self.ossVersion = value
        }
    }
}

public class UpgradeSddpVersionResponseBody : Tea.TeaModel {
    public var content: String?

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
        if self.content != nil {
            map["Content"] = self.content!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Content"] as? String {
            self.content = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class UpgradeSddpVersionResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpgradeSddpVersionResponseBody?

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
            var model = UpgradeSddpVersionResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
