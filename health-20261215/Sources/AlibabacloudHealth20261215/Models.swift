import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class GetIncidentRequest : Tea.TeaModel {
    public var incidentId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.incidentId != nil {
            map["IncidentId"] = self.incidentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncidentId"] as? String {
            self.incidentId = value
        }
    }
}

public class GetIncidentResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class Title : Tea.TeaModel {
            public var en: String?

            public var zh: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.en != nil {
                    map["En"] = self.en!
                }
                if self.zh != nil {
                    map["Zh"] = self.zh!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["En"] as? String {
                    self.en = value
                }
                if let value = dict["Zh"] as? String {
                    self.zh = value
                }
            }
        }
        public var endTimeStamp: Int64?

        public var lastUpdateTimeStamp: Int64?

        public var phdType: String?

        public var startTimeStamp: Int64?

        public var status: Int32?

        public var title: GetIncidentResponseBody.Data.Title?

        public var vid: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.title?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.endTimeStamp != nil {
                map["EndTimeStamp"] = self.endTimeStamp!
            }
            if self.lastUpdateTimeStamp != nil {
                map["LastUpdateTimeStamp"] = self.lastUpdateTimeStamp!
            }
            if self.phdType != nil {
                map["PhdType"] = self.phdType!
            }
            if self.startTimeStamp != nil {
                map["StartTimeStamp"] = self.startTimeStamp!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.title != nil {
                map["Title"] = self.title?.toMap()
            }
            if self.vid != nil {
                map["Vid"] = self.vid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["EndTimeStamp"] as? Int64 {
                self.endTimeStamp = value
            }
            if let value = dict["LastUpdateTimeStamp"] as? Int64 {
                self.lastUpdateTimeStamp = value
            }
            if let value = dict["PhdType"] as? String {
                self.phdType = value
            }
            if let value = dict["StartTimeStamp"] as? Int64 {
                self.startTimeStamp = value
            }
            if let value = dict["Status"] as? Int32 {
                self.status = value
            }
            if let value = dict["Title"] as? [String: Any?] {
                var model = GetIncidentResponseBody.Data.Title()
                model.fromMap(value)
                self.title = model
            }
            if let value = dict["Vid"] as? String {
                self.vid = value
            }
        }
    }
    public var code: Int32?

    public var data: GetIncidentResponseBody.Data?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetIncidentResponseBody.Data()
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

public class GetIncidentResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetIncidentResponseBody?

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
            var model = GetIncidentResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class GetIncidentApiGrayStatusRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class GetIncidentApiGrayStatusResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public var openApiEnabled: Bool?

        public var uid: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.openApiEnabled != nil {
                map["OpenApiEnabled"] = self.openApiEnabled!
            }
            if self.uid != nil {
                map["Uid"] = self.uid!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["OpenApiEnabled"] as? Bool {
                self.openApiEnabled = value
            }
            if let value = dict["Uid"] as? String {
                self.uid = value
            }
        }
    }
    public var code: Int32?

    public var data: GetIncidentApiGrayStatusResponseBody.Data?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = GetIncidentApiGrayStatusResponseBody.Data()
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

public class GetIncidentApiGrayStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: GetIncidentApiGrayStatusResponseBody?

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
            var model = GetIncidentApiGrayStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIncidentImpactProductsRequest : Tea.TeaModel {
    public var incidentId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.incidentId != nil {
            map["IncidentId"] = self.incidentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncidentId"] as? String {
            self.incidentId = value
        }
    }
}

public class ListIncidentImpactProductsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ProductName : Tea.TeaModel {
            public var en: String?

            public var zh: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.en != nil {
                    map["En"] = self.en!
                }
                if self.zh != nil {
                    map["Zh"] = self.zh!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["En"] as? String {
                    self.en = value
                }
                if let value = dict["Zh"] as? String {
                    self.zh = value
                }
            }
        }
        public var productCode: String?

        public var productName: ListIncidentImpactProductsResponseBody.Data.ProductName?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.productName?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.productName != nil {
                map["ProductName"] = self.productName?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["ProductName"] as? [String: Any?] {
                var model = ListIncidentImpactProductsResponseBody.Data.ProductName()
                model.fromMap(value)
                self.productName = model
            }
        }
    }
    public var code: Int32?

    public var data: [ListIncidentImpactProductsResponseBody.Data]?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListIncidentImpactProductsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListIncidentImpactProductsResponseBody.Data()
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

public class ListIncidentImpactProductsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIncidentImpactProductsResponseBody?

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
            var model = ListIncidentImpactProductsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIncidentImpactRegionsRequest : Tea.TeaModel {
    public var incidentId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.incidentId != nil {
            map["IncidentId"] = self.incidentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncidentId"] as? String {
            self.incidentId = value
        }
    }
}

public class ListIncidentImpactRegionsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class RegionName : Tea.TeaModel {
            public var en: String?

            public var zh: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.en != nil {
                    map["En"] = self.en!
                }
                if self.zh != nil {
                    map["Zh"] = self.zh!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["En"] as? String {
                    self.en = value
                }
                if let value = dict["Zh"] as? String {
                    self.zh = value
                }
            }
        }
        public var regionCode: String?

        public var regionName: ListIncidentImpactRegionsResponseBody.Data.RegionName?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.regionName?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.regionCode != nil {
                map["RegionCode"] = self.regionCode!
            }
            if self.regionName != nil {
                map["RegionName"] = self.regionName?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["RegionCode"] as? String {
                self.regionCode = value
            }
            if let value = dict["RegionName"] as? [String: Any?] {
                var model = ListIncidentImpactRegionsResponseBody.Data.RegionName()
                model.fromMap(value)
                self.regionName = model
            }
        }
    }
    public var code: Int32?

    public var data: [ListIncidentImpactRegionsResponseBody.Data]?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListIncidentImpactRegionsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListIncidentImpactRegionsResponseBody.Data()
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

public class ListIncidentImpactRegionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIncidentImpactRegionsResponseBody?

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
            var model = ListIncidentImpactRegionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIncidentImpactResourcesRequest : Tea.TeaModel {
    public var incidentId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var resourceId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.incidentId != nil {
            map["IncidentId"] = self.incidentId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncidentId"] as? String {
            self.incidentId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["ResourceId"] as? String {
            self.resourceId = value
        }
    }
}

public class ListIncidentImpactResourcesResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ApiPagination : Tea.TeaModel {
            public var limit: Int32?

            public var page: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.limit != nil {
                    map["Limit"] = self.limit!
                }
                if self.page != nil {
                    map["Page"] = self.page!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Limit"] as? Int32 {
                    self.limit = value
                }
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
            }
        }
        public class Data : Tea.TeaModel {
            public class Product : Tea.TeaModel {
                public class ProductName : Tea.TeaModel {
                    public var en: String?

                    public var zh: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.en != nil {
                            map["En"] = self.en!
                        }
                        if self.zh != nil {
                            map["Zh"] = self.zh!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["En"] as? String {
                            self.en = value
                        }
                        if let value = dict["Zh"] as? String {
                            self.zh = value
                        }
                    }
                }
                public var productCode: String?

                public var productName: ListIncidentImpactResourcesResponseBody.Data.Data.Product.ProductName?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.productName?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.productCode != nil {
                        map["ProductCode"] = self.productCode!
                    }
                    if self.productName != nil {
                        map["ProductName"] = self.productName?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ProductCode"] as? String {
                        self.productCode = value
                    }
                    if let value = dict["ProductName"] as? [String: Any?] {
                        var model = ListIncidentImpactResourcesResponseBody.Data.Data.Product.ProductName()
                        model.fromMap(value)
                        self.productName = model
                    }
                }
            }
            public class Region : Tea.TeaModel {
                public class RegionName : Tea.TeaModel {
                    public var en: String?

                    public var zh: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.en != nil {
                            map["En"] = self.en!
                        }
                        if self.zh != nil {
                            map["Zh"] = self.zh!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["En"] as? String {
                            self.en = value
                        }
                        if let value = dict["Zh"] as? String {
                            self.zh = value
                        }
                    }
                }
                public var regionCode: String?

                public var regionName: ListIncidentImpactResourcesResponseBody.Data.Data.Region.RegionName?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.regionName?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.regionCode != nil {
                        map["RegionCode"] = self.regionCode!
                    }
                    if self.regionName != nil {
                        map["RegionName"] = self.regionName?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["RegionCode"] as? String {
                        self.regionCode = value
                    }
                    if let value = dict["RegionName"] as? [String: Any?] {
                        var model = ListIncidentImpactResourcesResponseBody.Data.Data.Region.RegionName()
                        model.fromMap(value)
                        self.regionName = model
                    }
                }
            }
            public var product: ListIncidentImpactResourcesResponseBody.Data.Data.Product?

            public var region: ListIncidentImpactResourcesResponseBody.Data.Data.Region?

            public var resourceId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.product?.validate()
                try self.region?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.product != nil {
                    map["Product"] = self.product?.toMap()
                }
                if self.region != nil {
                    map["Region"] = self.region?.toMap()
                }
                if self.resourceId != nil {
                    map["ResourceId"] = self.resourceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Product"] as? [String: Any?] {
                    var model = ListIncidentImpactResourcesResponseBody.Data.Data.Product()
                    model.fromMap(value)
                    self.product = model
                }
                if let value = dict["Region"] as? [String: Any?] {
                    var model = ListIncidentImpactResourcesResponseBody.Data.Data.Region()
                    model.fromMap(value)
                    self.region = model
                }
                if let value = dict["ResourceId"] as? String {
                    self.resourceId = value
                }
            }
        }
        public var apiPagination: ListIncidentImpactResourcesResponseBody.Data.ApiPagination?

        public var data: [ListIncidentImpactResourcesResponseBody.Data.Data]?

        public var total: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.apiPagination?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiPagination != nil {
                map["ApiPagination"] = self.apiPagination?.toMap()
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ApiPagination"] as? [String: Any?] {
                var model = ListIncidentImpactResourcesResponseBody.Data.ApiPagination()
                model.fromMap(value)
                self.apiPagination = model
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [ListIncidentImpactResourcesResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = ListIncidentImpactResourcesResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
        }
    }
    public var code: Int32?

    public var data: ListIncidentImpactResourcesResponseBody.Data?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListIncidentImpactResourcesResponseBody.Data()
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

public class ListIncidentImpactResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIncidentImpactResourcesResponseBody?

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
            var model = ListIncidentImpactResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIncidentProgressRequest : Tea.TeaModel {
    public var incidentId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.incidentId != nil {
            map["IncidentId"] = self.incidentId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["IncidentId"] as? String {
            self.incidentId = value
        }
    }
}

public class ListIncidentProgressResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ProgressDesc : Tea.TeaModel {
            public var en: String?

            public var zh: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.en != nil {
                    map["En"] = self.en!
                }
                if self.zh != nil {
                    map["Zh"] = self.zh!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["En"] as? String {
                    self.en = value
                }
                if let value = dict["Zh"] as? String {
                    self.zh = value
                }
            }
        }
        public var gmtCreateTimeStamp: Int64?

        public var phdVid: String?

        public var progressDesc: ListIncidentProgressResponseBody.Data.ProgressDesc?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.progressDesc?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.gmtCreateTimeStamp != nil {
                map["GmtCreateTimeStamp"] = self.gmtCreateTimeStamp!
            }
            if self.phdVid != nil {
                map["PhdVid"] = self.phdVid!
            }
            if self.progressDesc != nil {
                map["ProgressDesc"] = self.progressDesc?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["GmtCreateTimeStamp"] as? Int64 {
                self.gmtCreateTimeStamp = value
            }
            if let value = dict["PhdVid"] as? String {
                self.phdVid = value
            }
            if let value = dict["ProgressDesc"] as? [String: Any?] {
                var model = ListIncidentProgressResponseBody.Data.ProgressDesc()
                model.fromMap(value)
                self.progressDesc = model
            }
        }
    }
    public var code: Int32?

    public var data: [ListIncidentProgressResponseBody.Data]?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListIncidentProgressResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListIncidentProgressResponseBody.Data()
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

public class ListIncidentProgressResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIncidentProgressResponseBody?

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
            var model = ListIncidentProgressResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListIncidentsRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var productCode: String?

    public var regionCode: String?

    public var startTime: String?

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
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.regionCode != nil {
            map["RegionCode"] = self.regionCode!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
        }
        if self.status != nil {
            map["Status"] = self.status!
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
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["RegionCode"] as? String {
            self.regionCode = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class ListIncidentsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ApiPagination : Tea.TeaModel {
            public var limit: Int32?

            public var page: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.limit != nil {
                    map["Limit"] = self.limit!
                }
                if self.page != nil {
                    map["Page"] = self.page!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Limit"] as? Int32 {
                    self.limit = value
                }
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
            }
        }
        public class Data : Tea.TeaModel {
            public class ImpactProducts : Tea.TeaModel {
                public class ProductName : Tea.TeaModel {
                    public var en: String?

                    public var zh: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.en != nil {
                            map["En"] = self.en!
                        }
                        if self.zh != nil {
                            map["Zh"] = self.zh!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["En"] as? String {
                            self.en = value
                        }
                        if let value = dict["Zh"] as? String {
                            self.zh = value
                        }
                    }
                }
                public var productCode: String?

                public var productName: ListIncidentsResponseBody.Data.Data.ImpactProducts.ProductName?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.productName?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.productCode != nil {
                        map["ProductCode"] = self.productCode!
                    }
                    if self.productName != nil {
                        map["ProductName"] = self.productName?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ProductCode"] as? String {
                        self.productCode = value
                    }
                    if let value = dict["ProductName"] as? [String: Any?] {
                        var model = ListIncidentsResponseBody.Data.Data.ImpactProducts.ProductName()
                        model.fromMap(value)
                        self.productName = model
                    }
                }
            }
            public class ImpactRegions : Tea.TeaModel {
                public class RegionName : Tea.TeaModel {
                    public var en: String?

                    public var zh: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.en != nil {
                            map["En"] = self.en!
                        }
                        if self.zh != nil {
                            map["Zh"] = self.zh!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["En"] as? String {
                            self.en = value
                        }
                        if let value = dict["Zh"] as? String {
                            self.zh = value
                        }
                    }
                }
                public var regionCode: String?

                public var regionName: ListIncidentsResponseBody.Data.Data.ImpactRegions.RegionName?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.regionName?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.regionCode != nil {
                        map["RegionCode"] = self.regionCode!
                    }
                    if self.regionName != nil {
                        map["RegionName"] = self.regionName?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["RegionCode"] as? String {
                        self.regionCode = value
                    }
                    if let value = dict["RegionName"] as? [String: Any?] {
                        var model = ListIncidentsResponseBody.Data.Data.ImpactRegions.RegionName()
                        model.fromMap(value)
                        self.regionName = model
                    }
                }
            }
            public class Title : Tea.TeaModel {
                public var en: String?

                public var zh: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.en != nil {
                        map["En"] = self.en!
                    }
                    if self.zh != nil {
                        map["Zh"] = self.zh!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["En"] as? String {
                        self.en = value
                    }
                    if let value = dict["Zh"] as? String {
                        self.zh = value
                    }
                }
            }
            public var gmtCreateTimeStamp: Int64?

            public var impactProducts: [ListIncidentsResponseBody.Data.Data.ImpactProducts]?

            public var impactRegions: [ListIncidentsResponseBody.Data.Data.ImpactRegions]?

            public var lastUpdateTimeStamp: Int64?

            public var phdType: String?

            public var startTimeStamp: Int64?

            public var status: Int32?

            public var title: ListIncidentsResponseBody.Data.Data.Title?

            public var vid: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.title?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.gmtCreateTimeStamp != nil {
                    map["GmtCreateTimeStamp"] = self.gmtCreateTimeStamp!
                }
                if self.impactProducts != nil {
                    var tmp : [Any] = []
                    for k in self.impactProducts! {
                        tmp.append(k.toMap())
                    }
                    map["ImpactProducts"] = tmp
                }
                if self.impactRegions != nil {
                    var tmp : [Any] = []
                    for k in self.impactRegions! {
                        tmp.append(k.toMap())
                    }
                    map["ImpactRegions"] = tmp
                }
                if self.lastUpdateTimeStamp != nil {
                    map["LastUpdateTimeStamp"] = self.lastUpdateTimeStamp!
                }
                if self.phdType != nil {
                    map["PhdType"] = self.phdType!
                }
                if self.startTimeStamp != nil {
                    map["StartTimeStamp"] = self.startTimeStamp!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.title != nil {
                    map["Title"] = self.title?.toMap()
                }
                if self.vid != nil {
                    map["Vid"] = self.vid!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["GmtCreateTimeStamp"] as? Int64 {
                    self.gmtCreateTimeStamp = value
                }
                if let value = dict["ImpactProducts"] as? [Any?] {
                    var tmp : [ListIncidentsResponseBody.Data.Data.ImpactProducts] = []
                    for v in value {
                        if v != nil {
                            var model = ListIncidentsResponseBody.Data.Data.ImpactProducts()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.impactProducts = tmp
                }
                if let value = dict["ImpactRegions"] as? [Any?] {
                    var tmp : [ListIncidentsResponseBody.Data.Data.ImpactRegions] = []
                    for v in value {
                        if v != nil {
                            var model = ListIncidentsResponseBody.Data.Data.ImpactRegions()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.impactRegions = tmp
                }
                if let value = dict["LastUpdateTimeStamp"] as? Int64 {
                    self.lastUpdateTimeStamp = value
                }
                if let value = dict["PhdType"] as? String {
                    self.phdType = value
                }
                if let value = dict["StartTimeStamp"] as? Int64 {
                    self.startTimeStamp = value
                }
                if let value = dict["Status"] as? Int32 {
                    self.status = value
                }
                if let value = dict["Title"] as? [String: Any?] {
                    var model = ListIncidentsResponseBody.Data.Data.Title()
                    model.fromMap(value)
                    self.title = model
                }
                if let value = dict["Vid"] as? String {
                    self.vid = value
                }
            }
        }
        public var apiPagination: ListIncidentsResponseBody.Data.ApiPagination?

        public var data: [ListIncidentsResponseBody.Data.Data]?

        public var total: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.apiPagination?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiPagination != nil {
                map["ApiPagination"] = self.apiPagination?.toMap()
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ApiPagination"] as? [String: Any?] {
                var model = ListIncidentsResponseBody.Data.ApiPagination()
                model.fromMap(value)
                self.apiPagination = model
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [ListIncidentsResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = ListIncidentsResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
        }
    }
    public var code: Int32?

    public var data: ListIncidentsResponseBody.Data?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListIncidentsResponseBody.Data()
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

public class ListIncidentsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListIncidentsResponseBody?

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
            var model = ListIncidentsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListServiceIncidentsRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var productCode: String?

    public var regionCode: String?

    public var startTime: String?

    public override init() {
        super.init()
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
        if self.productCode != nil {
            map["ProductCode"] = self.productCode!
        }
        if self.regionCode != nil {
            map["RegionCode"] = self.regionCode!
        }
        if self.startTime != nil {
            map["StartTime"] = self.startTime!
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
        if let value = dict["ProductCode"] as? String {
            self.productCode = value
        }
        if let value = dict["RegionCode"] as? String {
            self.regionCode = value
        }
        if let value = dict["StartTime"] as? String {
            self.startTime = value
        }
    }
}

public class ListServiceIncidentsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ApiPagination : Tea.TeaModel {
            public var limit: Int32?

            public var page: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.limit != nil {
                    map["Limit"] = self.limit!
                }
                if self.page != nil {
                    map["Page"] = self.page!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Limit"] as? Int32 {
                    self.limit = value
                }
                if let value = dict["Page"] as? Int32 {
                    self.page = value
                }
            }
        }
        public class Data : Tea.TeaModel {
            public class ImpactProducts : Tea.TeaModel {
                public class ProductName : Tea.TeaModel {
                    public var en: String?

                    public var zh: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.en != nil {
                            map["En"] = self.en!
                        }
                        if self.zh != nil {
                            map["Zh"] = self.zh!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["En"] as? String {
                            self.en = value
                        }
                        if let value = dict["Zh"] as? String {
                            self.zh = value
                        }
                    }
                }
                public var productCode: String?

                public var productName: ListServiceIncidentsResponseBody.Data.Data.ImpactProducts.ProductName?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.productName?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.productCode != nil {
                        map["ProductCode"] = self.productCode!
                    }
                    if self.productName != nil {
                        map["ProductName"] = self.productName?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ProductCode"] as? String {
                        self.productCode = value
                    }
                    if let value = dict["ProductName"] as? [String: Any?] {
                        var model = ListServiceIncidentsResponseBody.Data.Data.ImpactProducts.ProductName()
                        model.fromMap(value)
                        self.productName = model
                    }
                }
            }
            public class ImpactRegions : Tea.TeaModel {
                public class RegionName : Tea.TeaModel {
                    public var en: String?

                    public var zh: String?

                    public override init() {
                        super.init()
                    }

                    public init(_ dict: [String: Any]) {
                        super.init()
                        self.fromMap(dict)
                    }

                    public override func validate() throws -> Void {
                    }

                    public override func toMap() -> [String : Any] {
                        var map = super.toMap()
                        if self.en != nil {
                            map["En"] = self.en!
                        }
                        if self.zh != nil {
                            map["Zh"] = self.zh!
                        }
                        return map
                    }

                    public override func fromMap(_ dict: [String: Any?]?) -> Void {
                        guard let dict else { return }
                        if let value = dict["En"] as? String {
                            self.en = value
                        }
                        if let value = dict["Zh"] as? String {
                            self.zh = value
                        }
                    }
                }
                public var regionCode: String?

                public var regionName: ListServiceIncidentsResponseBody.Data.Data.ImpactRegions.RegionName?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                    try self.regionName?.validate()
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.regionCode != nil {
                        map["RegionCode"] = self.regionCode!
                    }
                    if self.regionName != nil {
                        map["RegionName"] = self.regionName?.toMap()
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["RegionCode"] as? String {
                        self.regionCode = value
                    }
                    if let value = dict["RegionName"] as? [String: Any?] {
                        var model = ListServiceIncidentsResponseBody.Data.Data.ImpactRegions.RegionName()
                        model.fromMap(value)
                        self.regionName = model
                    }
                }
            }
            public class Title : Tea.TeaModel {
                public var en: String?

                public var zh: String?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.en != nil {
                        map["En"] = self.en!
                    }
                    if self.zh != nil {
                        map["Zh"] = self.zh!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["En"] as? String {
                        self.en = value
                    }
                    if let value = dict["Zh"] as? String {
                        self.zh = value
                    }
                }
            }
            public var gmtCreateTimeStamp: Int64?

            public var impactProducts: [ListServiceIncidentsResponseBody.Data.Data.ImpactProducts]?

            public var impactRegions: [ListServiceIncidentsResponseBody.Data.Data.ImpactRegions]?

            public var lastUpdateTimeStamp: Int64?

            public var phdType: String?

            public var startTimeStamp: Int64?

            public var status: Int32?

            public var title: ListServiceIncidentsResponseBody.Data.Data.Title?

            public var vid: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.title?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.gmtCreateTimeStamp != nil {
                    map["GmtCreateTimeStamp"] = self.gmtCreateTimeStamp!
                }
                if self.impactProducts != nil {
                    var tmp : [Any] = []
                    for k in self.impactProducts! {
                        tmp.append(k.toMap())
                    }
                    map["ImpactProducts"] = tmp
                }
                if self.impactRegions != nil {
                    var tmp : [Any] = []
                    for k in self.impactRegions! {
                        tmp.append(k.toMap())
                    }
                    map["ImpactRegions"] = tmp
                }
                if self.lastUpdateTimeStamp != nil {
                    map["LastUpdateTimeStamp"] = self.lastUpdateTimeStamp!
                }
                if self.phdType != nil {
                    map["PhdType"] = self.phdType!
                }
                if self.startTimeStamp != nil {
                    map["StartTimeStamp"] = self.startTimeStamp!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.title != nil {
                    map["Title"] = self.title?.toMap()
                }
                if self.vid != nil {
                    map["Vid"] = self.vid!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["GmtCreateTimeStamp"] as? Int64 {
                    self.gmtCreateTimeStamp = value
                }
                if let value = dict["ImpactProducts"] as? [Any?] {
                    var tmp : [ListServiceIncidentsResponseBody.Data.Data.ImpactProducts] = []
                    for v in value {
                        if v != nil {
                            var model = ListServiceIncidentsResponseBody.Data.Data.ImpactProducts()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.impactProducts = tmp
                }
                if let value = dict["ImpactRegions"] as? [Any?] {
                    var tmp : [ListServiceIncidentsResponseBody.Data.Data.ImpactRegions] = []
                    for v in value {
                        if v != nil {
                            var model = ListServiceIncidentsResponseBody.Data.Data.ImpactRegions()
                            if v != nil {
                                model.fromMap(v as? [String: Any?])
                            }
                            tmp.append(model)
                        }
                    }
                    self.impactRegions = tmp
                }
                if let value = dict["LastUpdateTimeStamp"] as? Int64 {
                    self.lastUpdateTimeStamp = value
                }
                if let value = dict["PhdType"] as? String {
                    self.phdType = value
                }
                if let value = dict["StartTimeStamp"] as? Int64 {
                    self.startTimeStamp = value
                }
                if let value = dict["Status"] as? Int32 {
                    self.status = value
                }
                if let value = dict["Title"] as? [String: Any?] {
                    var model = ListServiceIncidentsResponseBody.Data.Data.Title()
                    model.fromMap(value)
                    self.title = model
                }
                if let value = dict["Vid"] as? String {
                    self.vid = value
                }
            }
        }
        public var apiPagination: ListServiceIncidentsResponseBody.Data.ApiPagination?

        public var data: [ListServiceIncidentsResponseBody.Data.Data]?

        public var total: Int64?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.apiPagination?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.apiPagination != nil {
                map["ApiPagination"] = self.apiPagination?.toMap()
            }
            if self.data != nil {
                var tmp : [Any] = []
                for k in self.data! {
                    tmp.append(k.toMap())
                }
                map["Data"] = tmp
            }
            if self.total != nil {
                map["Total"] = self.total!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ApiPagination"] as? [String: Any?] {
                var model = ListServiceIncidentsResponseBody.Data.ApiPagination()
                model.fromMap(value)
                self.apiPagination = model
            }
            if let value = dict["Data"] as? [Any?] {
                var tmp : [ListServiceIncidentsResponseBody.Data.Data] = []
                for v in value {
                    if v != nil {
                        var model = ListServiceIncidentsResponseBody.Data.Data()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.data = tmp
            }
            if let value = dict["Total"] as? Int64 {
                self.total = value
            }
        }
    }
    public var code: Int32?

    public var data: ListServiceIncidentsResponseBody.Data?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [String: Any?] {
            var model = ListServiceIncidentsResponseBody.Data()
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

public class ListServiceIncidentsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListServiceIncidentsResponseBody?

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
            var model = ListServiceIncidentsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSupportedProductsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ListSupportedProductsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class ProductName : Tea.TeaModel {
            public var en: String?

            public var zh: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.en != nil {
                    map["En"] = self.en!
                }
                if self.zh != nil {
                    map["Zh"] = self.zh!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["En"] as? String {
                    self.en = value
                }
                if let value = dict["Zh"] as? String {
                    self.zh = value
                }
            }
        }
        public var productCode: String?

        public var productName: ListSupportedProductsResponseBody.Data.ProductName?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.productName?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.productCode != nil {
                map["ProductCode"] = self.productCode!
            }
            if self.productName != nil {
                map["ProductName"] = self.productName?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ProductCode"] as? String {
                self.productCode = value
            }
            if let value = dict["ProductName"] as? [String: Any?] {
                var model = ListSupportedProductsResponseBody.Data.ProductName()
                model.fromMap(value)
                self.productName = model
            }
        }
    }
    public var code: Int32?

    public var data: [ListSupportedProductsResponseBody.Data]?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListSupportedProductsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListSupportedProductsResponseBody.Data()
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

public class ListSupportedProductsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSupportedProductsResponseBody?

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
            var model = ListSupportedProductsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListSupportedRegionsRequest : Tea.TeaModel {

    public override init() {
        super.init()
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

public class ListSupportedRegionsResponseBody : Tea.TeaModel {
    public class Data : Tea.TeaModel {
        public class RegionName : Tea.TeaModel {
            public var en: String?

            public var zh: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.en != nil {
                    map["En"] = self.en!
                }
                if self.zh != nil {
                    map["Zh"] = self.zh!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["En"] as? String {
                    self.en = value
                }
                if let value = dict["Zh"] as? String {
                    self.zh = value
                }
            }
        }
        public var regionCode: String?

        public var regionName: ListSupportedRegionsResponseBody.Data.RegionName?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
            try self.regionName?.validate()
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.regionCode != nil {
                map["RegionCode"] = self.regionCode!
            }
            if self.regionName != nil {
                map["RegionName"] = self.regionName?.toMap()
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["RegionCode"] as? String {
                self.regionCode = value
            }
            if let value = dict["RegionName"] as? [String: Any?] {
                var model = ListSupportedRegionsResponseBody.Data.RegionName()
                model.fromMap(value)
                self.regionName = model
            }
        }
    }
    public var code: Int32?

    public var data: [ListSupportedRegionsResponseBody.Data]?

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
        if let value = dict["Code"] as? Int32 {
            self.code = value
        }
        if let value = dict["Data"] as? [Any?] {
            var tmp : [ListSupportedRegionsResponseBody.Data] = []
            for v in value {
                if v != nil {
                    var model = ListSupportedRegionsResponseBody.Data()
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

public class ListSupportedRegionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListSupportedRegionsResponseBody?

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
            var model = ListSupportedRegionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
