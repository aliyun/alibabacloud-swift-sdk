import Foundation
import Tea
import TeaUtils
import AlibabacloudGatewayPOP
import AlibabacloudOpenApi
import AlibabaCloudOpenApiUtil
import AlibabacloudEndpointUtil

public class AddSharesToExpressSyncRequest : Tea.TeaModel {
    public var expressSyncId: String?

    public var gatewayShares: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expressSyncId != nil {
            map["ExpressSyncId"] = self.expressSyncId!
        }
        if self.gatewayShares != nil {
            map["GatewayShares"] = self.gatewayShares!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpressSyncId"] as? String {
            self.expressSyncId = value
        }
        if let value = dict["GatewayShares"] as? String {
            self.gatewayShares = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class AddSharesToExpressSyncResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var mnsFullSyncDelay: Int64?

    public var mnsInnerEndpoint: String?

    public var mnsPublicEndpoint: String?

    public var mnsQueues: String?

    public var mnsTopic: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.mnsFullSyncDelay != nil {
            map["MnsFullSyncDelay"] = self.mnsFullSyncDelay!
        }
        if self.mnsInnerEndpoint != nil {
            map["MnsInnerEndpoint"] = self.mnsInnerEndpoint!
        }
        if self.mnsPublicEndpoint != nil {
            map["MnsPublicEndpoint"] = self.mnsPublicEndpoint!
        }
        if self.mnsQueues != nil {
            map["MnsQueues"] = self.mnsQueues!
        }
        if self.mnsTopic != nil {
            map["MnsTopic"] = self.mnsTopic!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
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
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["MnsFullSyncDelay"] as? Int64 {
            self.mnsFullSyncDelay = value
        }
        if let value = dict["MnsInnerEndpoint"] as? String {
            self.mnsInnerEndpoint = value
        }
        if let value = dict["MnsPublicEndpoint"] as? String {
            self.mnsPublicEndpoint = value
        }
        if let value = dict["MnsQueues"] as? String {
            self.mnsQueues = value
        }
        if let value = dict["MnsTopic"] as? String {
            self.mnsTopic = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class AddSharesToExpressSyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: AddSharesToExpressSyncResponseBody?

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
            var model = AddSharesToExpressSyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateExpressSyncRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketPrefix: String?

    public var bucketRegion: String?

    public var description_: String?

    public var name: String?

    public var securityToken: String?

    public override init() {
        super.init()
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
        if self.bucketPrefix != nil {
            map["BucketPrefix"] = self.bucketPrefix!
        }
        if self.bucketRegion != nil {
            map["BucketRegion"] = self.bucketRegion!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketPrefix"] as? String {
            self.bucketPrefix = value
        }
        if let value = dict["BucketRegion"] as? String {
            self.bucketRegion = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class CreateExpressSyncResponseBody : Tea.TeaModel {
    public var code: String?

    public var expressSyncId: String?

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
        if self.expressSyncId != nil {
            map["ExpressSyncId"] = self.expressSyncId!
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
        if let value = dict["ExpressSyncId"] as? String {
            self.expressSyncId = value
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

public class CreateExpressSyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateExpressSyncResponseBody?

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
            var model = CreateExpressSyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGatewayRequest : Tea.TeaModel {
    public var category: String?

    public var description_: String?

    public var gatewayClass: String?

    public var location: String?

    public var name: String?

    public var postPaid: Bool?

    public var publicNetworkBandwidth: Int32?

    public var releaseAfterExpiration: Bool?

    public var resourceRegionId: String?

    public var secondaryVSwitchId: String?

    public var securityToken: String?

    public var storageBundleId: String?

    public var type: String?

    public var untrustedEnvId: String?

    public var untrustedEnvInstanceType: String?

    public var vSwitchId: String?

    public override init() {
        super.init()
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
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.gatewayClass != nil {
            map["GatewayClass"] = self.gatewayClass!
        }
        if self.location != nil {
            map["Location"] = self.location!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.postPaid != nil {
            map["PostPaid"] = self.postPaid!
        }
        if self.publicNetworkBandwidth != nil {
            map["PublicNetworkBandwidth"] = self.publicNetworkBandwidth!
        }
        if self.releaseAfterExpiration != nil {
            map["ReleaseAfterExpiration"] = self.releaseAfterExpiration!
        }
        if self.resourceRegionId != nil {
            map["ResourceRegionId"] = self.resourceRegionId!
        }
        if self.secondaryVSwitchId != nil {
            map["SecondaryVSwitchId"] = self.secondaryVSwitchId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.untrustedEnvId != nil {
            map["UntrustedEnvId"] = self.untrustedEnvId!
        }
        if self.untrustedEnvInstanceType != nil {
            map["UntrustedEnvInstanceType"] = self.untrustedEnvInstanceType!
        }
        if self.vSwitchId != nil {
            map["VSwitchId"] = self.vSwitchId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Category"] as? String {
            self.category = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["GatewayClass"] as? String {
            self.gatewayClass = value
        }
        if let value = dict["Location"] as? String {
            self.location = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PostPaid"] as? Bool {
            self.postPaid = value
        }
        if let value = dict["PublicNetworkBandwidth"] as? Int32 {
            self.publicNetworkBandwidth = value
        }
        if let value = dict["ReleaseAfterExpiration"] as? Bool {
            self.releaseAfterExpiration = value
        }
        if let value = dict["ResourceRegionId"] as? String {
            self.resourceRegionId = value
        }
        if let value = dict["SecondaryVSwitchId"] as? String {
            self.secondaryVSwitchId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["UntrustedEnvId"] as? String {
            self.untrustedEnvId = value
        }
        if let value = dict["UntrustedEnvInstanceType"] as? String {
            self.untrustedEnvInstanceType = value
        }
        if let value = dict["VSwitchId"] as? String {
            self.vSwitchId = value
        }
    }
}

public class CreateGatewayResponseBody : Tea.TeaModel {
    public var buyURL: String?

    public var code: String?

    public var gatewayId: String?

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
        if self.buyURL != nil {
            map["BuyURL"] = self.buyURL!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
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
        if let value = dict["BuyURL"] as? String {
            self.buyURL = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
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

public class CreateGatewayResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGatewayResponseBody?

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
            var model = CreateGatewayResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGatewayBlockVolumeRequest : Tea.TeaModel {
    public var cacheMode: String?

    public var chapEnabled: Bool?

    public var chapInPassword: String?

    public var chapInUser: String?

    public var chunkSize: Int32?

    public var gatewayId: String?

    public var localFilePath: String?

    public var name: String?

    public var ossBucketName: String?

    public var ossBucketRegionId: String?

    public var ossBucketSsl: Bool?

    public var ossEndpoint: String?

    public var recovery: Bool?

    public var securityToken: String?

    public var size: Int64?

    public var volumeProtocol: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cacheMode != nil {
            map["CacheMode"] = self.cacheMode!
        }
        if self.chapEnabled != nil {
            map["ChapEnabled"] = self.chapEnabled!
        }
        if self.chapInPassword != nil {
            map["ChapInPassword"] = self.chapInPassword!
        }
        if self.chapInUser != nil {
            map["ChapInUser"] = self.chapInUser!
        }
        if self.chunkSize != nil {
            map["ChunkSize"] = self.chunkSize!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.localFilePath != nil {
            map["LocalFilePath"] = self.localFilePath!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.ossBucketName != nil {
            map["OssBucketName"] = self.ossBucketName!
        }
        if self.ossBucketRegionId != nil {
            map["OssBucketRegionId"] = self.ossBucketRegionId!
        }
        if self.ossBucketSsl != nil {
            map["OssBucketSsl"] = self.ossBucketSsl!
        }
        if self.ossEndpoint != nil {
            map["OssEndpoint"] = self.ossEndpoint!
        }
        if self.recovery != nil {
            map["Recovery"] = self.recovery!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.size != nil {
            map["Size"] = self.size!
        }
        if self.volumeProtocol != nil {
            map["VolumeProtocol"] = self.volumeProtocol!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CacheMode"] as? String {
            self.cacheMode = value
        }
        if let value = dict["ChapEnabled"] as? Bool {
            self.chapEnabled = value
        }
        if let value = dict["ChapInPassword"] as? String {
            self.chapInPassword = value
        }
        if let value = dict["ChapInUser"] as? String {
            self.chapInUser = value
        }
        if let value = dict["ChunkSize"] as? Int32 {
            self.chunkSize = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["LocalFilePath"] as? String {
            self.localFilePath = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["OssBucketName"] as? String {
            self.ossBucketName = value
        }
        if let value = dict["OssBucketRegionId"] as? String {
            self.ossBucketRegionId = value
        }
        if let value = dict["OssBucketSsl"] as? Bool {
            self.ossBucketSsl = value
        }
        if let value = dict["OssEndpoint"] as? String {
            self.ossEndpoint = value
        }
        if let value = dict["Recovery"] as? Bool {
            self.recovery = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Size"] as? Int64 {
            self.size = value
        }
        if let value = dict["VolumeProtocol"] as? String {
            self.volumeProtocol = value
        }
    }
}

public class CreateGatewayBlockVolumeResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CreateGatewayBlockVolumeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGatewayBlockVolumeResponseBody?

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
            var model = CreateGatewayBlockVolumeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGatewayCacheDiskRequest : Tea.TeaModel {
    public var cacheDiskCategory: String?

    public var cacheDiskSizeInGB: Int64?

    public var gatewayId: String?

    public var performanceLevel: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cacheDiskCategory != nil {
            map["CacheDiskCategory"] = self.cacheDiskCategory!
        }
        if self.cacheDiskSizeInGB != nil {
            map["CacheDiskSizeInGB"] = self.cacheDiskSizeInGB!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.performanceLevel != nil {
            map["PerformanceLevel"] = self.performanceLevel!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CacheDiskCategory"] as? String {
            self.cacheDiskCategory = value
        }
        if let value = dict["CacheDiskSizeInGB"] as? Int64 {
            self.cacheDiskSizeInGB = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["PerformanceLevel"] as? String {
            self.performanceLevel = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class CreateGatewayCacheDiskResponseBody : Tea.TeaModel {
    public var buyURL: String?

    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.buyURL != nil {
            map["BuyURL"] = self.buyURL!
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BuyURL"] as? String {
            self.buyURL = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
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
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CreateGatewayCacheDiskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGatewayCacheDiskResponseBody?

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
            var model = CreateGatewayCacheDiskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGatewayFileShareRequest : Tea.TeaModel {
    public class BucketInfos : Tea.TeaModel {
        public var endpoint: String?

        public var name: String?

        public var pathPrefix: String?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.endpoint != nil {
                map["Endpoint"] = self.endpoint!
            }
            if self.name != nil {
                map["Name"] = self.name!
            }
            if self.pathPrefix != nil {
                map["PathPrefix"] = self.pathPrefix!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Endpoint"] as? String {
                self.endpoint = value
            }
            if let value = dict["Name"] as? String {
                self.name = value
            }
            if let value = dict["PathPrefix"] as? String {
                self.pathPrefix = value
            }
        }
    }
    public var accessBasedEnumeration: Bool?

    public var backendLimit: Int32?

    public var bindIPAddr: String?

    public var browsable: Bool?

    public var bucketInfos: [CreateGatewayFileShareRequest.BucketInfos]?

    public var bucketStub: Bool?

    public var bypassCacheRead: Bool?

    public var cacheMode: String?

    public var clientSideCmk: String?

    public var clientSideEncryption: Bool?

    public var directIO: Bool?

    public var downloadLimit: Int32?

    public var fastReclaim: Bool?

    public var frontendLimit: Int32?

    public var gatewayId: String?

    public var ignoreDelete: Bool?

    public var inPlace: Bool?

    public var kmsRotatePeriod: Int64?

    public var lagPeriod: Int64?

    public var localFilePath: String?

    public var name: String?

    public var nfsV4Optimization: Bool?

    public var ossBucketName: String?

    public var ossBucketRegionId: String?

    public var ossBucketSsl: Bool?

    public var ossEndpoint: String?

    public var partialSyncPaths: String?

    public var pathPrefix: String?

    public var pollingInterval: Int32?

    public var readOnlyClientList: String?

    public var readOnlyUserList: String?

    public var readWriteClientList: String?

    public var readWriteUserList: String?

    public var remoteSync: Bool?

    public var remoteSyncDownload: Bool?

    public var securityToken: String?

    public var serverSideAlgorithm: String?

    public var serverSideCmk: String?

    public var serverSideEncryption: Bool?

    public var shareProtocol: String?

    public var squash: String?

    public var supportArchive: Bool?

    public var transferAcceleration: Bool?

    public var windowsAcl: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessBasedEnumeration != nil {
            map["AccessBasedEnumeration"] = self.accessBasedEnumeration!
        }
        if self.backendLimit != nil {
            map["BackendLimit"] = self.backendLimit!
        }
        if self.bindIPAddr != nil {
            map["BindIPAddr"] = self.bindIPAddr!
        }
        if self.browsable != nil {
            map["Browsable"] = self.browsable!
        }
        if self.bucketInfos != nil {
            var tmp : [Any] = []
            for k in self.bucketInfos! {
                tmp.append(k.toMap())
            }
            map["BucketInfos"] = tmp
        }
        if self.bucketStub != nil {
            map["BucketStub"] = self.bucketStub!
        }
        if self.bypassCacheRead != nil {
            map["BypassCacheRead"] = self.bypassCacheRead!
        }
        if self.cacheMode != nil {
            map["CacheMode"] = self.cacheMode!
        }
        if self.clientSideCmk != nil {
            map["ClientSideCmk"] = self.clientSideCmk!
        }
        if self.clientSideEncryption != nil {
            map["ClientSideEncryption"] = self.clientSideEncryption!
        }
        if self.directIO != nil {
            map["DirectIO"] = self.directIO!
        }
        if self.downloadLimit != nil {
            map["DownloadLimit"] = self.downloadLimit!
        }
        if self.fastReclaim != nil {
            map["FastReclaim"] = self.fastReclaim!
        }
        if self.frontendLimit != nil {
            map["FrontendLimit"] = self.frontendLimit!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.ignoreDelete != nil {
            map["IgnoreDelete"] = self.ignoreDelete!
        }
        if self.inPlace != nil {
            map["InPlace"] = self.inPlace!
        }
        if self.kmsRotatePeriod != nil {
            map["KmsRotatePeriod"] = self.kmsRotatePeriod!
        }
        if self.lagPeriod != nil {
            map["LagPeriod"] = self.lagPeriod!
        }
        if self.localFilePath != nil {
            map["LocalFilePath"] = self.localFilePath!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.nfsV4Optimization != nil {
            map["NfsV4Optimization"] = self.nfsV4Optimization!
        }
        if self.ossBucketName != nil {
            map["OssBucketName"] = self.ossBucketName!
        }
        if self.ossBucketRegionId != nil {
            map["OssBucketRegionId"] = self.ossBucketRegionId!
        }
        if self.ossBucketSsl != nil {
            map["OssBucketSsl"] = self.ossBucketSsl!
        }
        if self.ossEndpoint != nil {
            map["OssEndpoint"] = self.ossEndpoint!
        }
        if self.partialSyncPaths != nil {
            map["PartialSyncPaths"] = self.partialSyncPaths!
        }
        if self.pathPrefix != nil {
            map["PathPrefix"] = self.pathPrefix!
        }
        if self.pollingInterval != nil {
            map["PollingInterval"] = self.pollingInterval!
        }
        if self.readOnlyClientList != nil {
            map["ReadOnlyClientList"] = self.readOnlyClientList!
        }
        if self.readOnlyUserList != nil {
            map["ReadOnlyUserList"] = self.readOnlyUserList!
        }
        if self.readWriteClientList != nil {
            map["ReadWriteClientList"] = self.readWriteClientList!
        }
        if self.readWriteUserList != nil {
            map["ReadWriteUserList"] = self.readWriteUserList!
        }
        if self.remoteSync != nil {
            map["RemoteSync"] = self.remoteSync!
        }
        if self.remoteSyncDownload != nil {
            map["RemoteSyncDownload"] = self.remoteSyncDownload!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverSideAlgorithm != nil {
            map["ServerSideAlgorithm"] = self.serverSideAlgorithm!
        }
        if self.serverSideCmk != nil {
            map["ServerSideCmk"] = self.serverSideCmk!
        }
        if self.serverSideEncryption != nil {
            map["ServerSideEncryption"] = self.serverSideEncryption!
        }
        if self.shareProtocol != nil {
            map["ShareProtocol"] = self.shareProtocol!
        }
        if self.squash != nil {
            map["Squash"] = self.squash!
        }
        if self.supportArchive != nil {
            map["SupportArchive"] = self.supportArchive!
        }
        if self.transferAcceleration != nil {
            map["TransferAcceleration"] = self.transferAcceleration!
        }
        if self.windowsAcl != nil {
            map["WindowsAcl"] = self.windowsAcl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessBasedEnumeration"] as? Bool {
            self.accessBasedEnumeration = value
        }
        if let value = dict["BackendLimit"] as? Int32 {
            self.backendLimit = value
        }
        if let value = dict["BindIPAddr"] as? String {
            self.bindIPAddr = value
        }
        if let value = dict["Browsable"] as? Bool {
            self.browsable = value
        }
        if let value = dict["BucketInfos"] as? [Any?] {
            var tmp : [CreateGatewayFileShareRequest.BucketInfos] = []
            for v in value {
                if v != nil {
                    var model = CreateGatewayFileShareRequest.BucketInfos()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.bucketInfos = tmp
        }
        if let value = dict["BucketStub"] as? Bool {
            self.bucketStub = value
        }
        if let value = dict["BypassCacheRead"] as? Bool {
            self.bypassCacheRead = value
        }
        if let value = dict["CacheMode"] as? String {
            self.cacheMode = value
        }
        if let value = dict["ClientSideCmk"] as? String {
            self.clientSideCmk = value
        }
        if let value = dict["ClientSideEncryption"] as? Bool {
            self.clientSideEncryption = value
        }
        if let value = dict["DirectIO"] as? Bool {
            self.directIO = value
        }
        if let value = dict["DownloadLimit"] as? Int32 {
            self.downloadLimit = value
        }
        if let value = dict["FastReclaim"] as? Bool {
            self.fastReclaim = value
        }
        if let value = dict["FrontendLimit"] as? Int32 {
            self.frontendLimit = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IgnoreDelete"] as? Bool {
            self.ignoreDelete = value
        }
        if let value = dict["InPlace"] as? Bool {
            self.inPlace = value
        }
        if let value = dict["KmsRotatePeriod"] as? Int64 {
            self.kmsRotatePeriod = value
        }
        if let value = dict["LagPeriod"] as? Int64 {
            self.lagPeriod = value
        }
        if let value = dict["LocalFilePath"] as? String {
            self.localFilePath = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["NfsV4Optimization"] as? Bool {
            self.nfsV4Optimization = value
        }
        if let value = dict["OssBucketName"] as? String {
            self.ossBucketName = value
        }
        if let value = dict["OssBucketRegionId"] as? String {
            self.ossBucketRegionId = value
        }
        if let value = dict["OssBucketSsl"] as? Bool {
            self.ossBucketSsl = value
        }
        if let value = dict["OssEndpoint"] as? String {
            self.ossEndpoint = value
        }
        if let value = dict["PartialSyncPaths"] as? String {
            self.partialSyncPaths = value
        }
        if let value = dict["PathPrefix"] as? String {
            self.pathPrefix = value
        }
        if let value = dict["PollingInterval"] as? Int32 {
            self.pollingInterval = value
        }
        if let value = dict["ReadOnlyClientList"] as? String {
            self.readOnlyClientList = value
        }
        if let value = dict["ReadOnlyUserList"] as? String {
            self.readOnlyUserList = value
        }
        if let value = dict["ReadWriteClientList"] as? String {
            self.readWriteClientList = value
        }
        if let value = dict["ReadWriteUserList"] as? String {
            self.readWriteUserList = value
        }
        if let value = dict["RemoteSync"] as? Bool {
            self.remoteSync = value
        }
        if let value = dict["RemoteSyncDownload"] as? Bool {
            self.remoteSyncDownload = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerSideAlgorithm"] as? String {
            self.serverSideAlgorithm = value
        }
        if let value = dict["ServerSideCmk"] as? String {
            self.serverSideCmk = value
        }
        if let value = dict["ServerSideEncryption"] as? Bool {
            self.serverSideEncryption = value
        }
        if let value = dict["ShareProtocol"] as? String {
            self.shareProtocol = value
        }
        if let value = dict["Squash"] as? String {
            self.squash = value
        }
        if let value = dict["SupportArchive"] as? Bool {
            self.supportArchive = value
        }
        if let value = dict["TransferAcceleration"] as? Bool {
            self.transferAcceleration = value
        }
        if let value = dict["WindowsAcl"] as? Bool {
            self.windowsAcl = value
        }
    }
}

public class CreateGatewayFileShareShrinkRequest : Tea.TeaModel {
    public var accessBasedEnumeration: Bool?

    public var backendLimit: Int32?

    public var bindIPAddr: String?

    public var browsable: Bool?

    public var bucketInfosShrink: String?

    public var bucketStub: Bool?

    public var bypassCacheRead: Bool?

    public var cacheMode: String?

    public var clientSideCmk: String?

    public var clientSideEncryption: Bool?

    public var directIO: Bool?

    public var downloadLimit: Int32?

    public var fastReclaim: Bool?

    public var frontendLimit: Int32?

    public var gatewayId: String?

    public var ignoreDelete: Bool?

    public var inPlace: Bool?

    public var kmsRotatePeriod: Int64?

    public var lagPeriod: Int64?

    public var localFilePath: String?

    public var name: String?

    public var nfsV4Optimization: Bool?

    public var ossBucketName: String?

    public var ossBucketRegionId: String?

    public var ossBucketSsl: Bool?

    public var ossEndpoint: String?

    public var partialSyncPaths: String?

    public var pathPrefix: String?

    public var pollingInterval: Int32?

    public var readOnlyClientList: String?

    public var readOnlyUserList: String?

    public var readWriteClientList: String?

    public var readWriteUserList: String?

    public var remoteSync: Bool?

    public var remoteSyncDownload: Bool?

    public var securityToken: String?

    public var serverSideAlgorithm: String?

    public var serverSideCmk: String?

    public var serverSideEncryption: Bool?

    public var shareProtocol: String?

    public var squash: String?

    public var supportArchive: Bool?

    public var transferAcceleration: Bool?

    public var windowsAcl: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessBasedEnumeration != nil {
            map["AccessBasedEnumeration"] = self.accessBasedEnumeration!
        }
        if self.backendLimit != nil {
            map["BackendLimit"] = self.backendLimit!
        }
        if self.bindIPAddr != nil {
            map["BindIPAddr"] = self.bindIPAddr!
        }
        if self.browsable != nil {
            map["Browsable"] = self.browsable!
        }
        if self.bucketInfosShrink != nil {
            map["BucketInfos"] = self.bucketInfosShrink!
        }
        if self.bucketStub != nil {
            map["BucketStub"] = self.bucketStub!
        }
        if self.bypassCacheRead != nil {
            map["BypassCacheRead"] = self.bypassCacheRead!
        }
        if self.cacheMode != nil {
            map["CacheMode"] = self.cacheMode!
        }
        if self.clientSideCmk != nil {
            map["ClientSideCmk"] = self.clientSideCmk!
        }
        if self.clientSideEncryption != nil {
            map["ClientSideEncryption"] = self.clientSideEncryption!
        }
        if self.directIO != nil {
            map["DirectIO"] = self.directIO!
        }
        if self.downloadLimit != nil {
            map["DownloadLimit"] = self.downloadLimit!
        }
        if self.fastReclaim != nil {
            map["FastReclaim"] = self.fastReclaim!
        }
        if self.frontendLimit != nil {
            map["FrontendLimit"] = self.frontendLimit!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.ignoreDelete != nil {
            map["IgnoreDelete"] = self.ignoreDelete!
        }
        if self.inPlace != nil {
            map["InPlace"] = self.inPlace!
        }
        if self.kmsRotatePeriod != nil {
            map["KmsRotatePeriod"] = self.kmsRotatePeriod!
        }
        if self.lagPeriod != nil {
            map["LagPeriod"] = self.lagPeriod!
        }
        if self.localFilePath != nil {
            map["LocalFilePath"] = self.localFilePath!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.nfsV4Optimization != nil {
            map["NfsV4Optimization"] = self.nfsV4Optimization!
        }
        if self.ossBucketName != nil {
            map["OssBucketName"] = self.ossBucketName!
        }
        if self.ossBucketRegionId != nil {
            map["OssBucketRegionId"] = self.ossBucketRegionId!
        }
        if self.ossBucketSsl != nil {
            map["OssBucketSsl"] = self.ossBucketSsl!
        }
        if self.ossEndpoint != nil {
            map["OssEndpoint"] = self.ossEndpoint!
        }
        if self.partialSyncPaths != nil {
            map["PartialSyncPaths"] = self.partialSyncPaths!
        }
        if self.pathPrefix != nil {
            map["PathPrefix"] = self.pathPrefix!
        }
        if self.pollingInterval != nil {
            map["PollingInterval"] = self.pollingInterval!
        }
        if self.readOnlyClientList != nil {
            map["ReadOnlyClientList"] = self.readOnlyClientList!
        }
        if self.readOnlyUserList != nil {
            map["ReadOnlyUserList"] = self.readOnlyUserList!
        }
        if self.readWriteClientList != nil {
            map["ReadWriteClientList"] = self.readWriteClientList!
        }
        if self.readWriteUserList != nil {
            map["ReadWriteUserList"] = self.readWriteUserList!
        }
        if self.remoteSync != nil {
            map["RemoteSync"] = self.remoteSync!
        }
        if self.remoteSyncDownload != nil {
            map["RemoteSyncDownload"] = self.remoteSyncDownload!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverSideAlgorithm != nil {
            map["ServerSideAlgorithm"] = self.serverSideAlgorithm!
        }
        if self.serverSideCmk != nil {
            map["ServerSideCmk"] = self.serverSideCmk!
        }
        if self.serverSideEncryption != nil {
            map["ServerSideEncryption"] = self.serverSideEncryption!
        }
        if self.shareProtocol != nil {
            map["ShareProtocol"] = self.shareProtocol!
        }
        if self.squash != nil {
            map["Squash"] = self.squash!
        }
        if self.supportArchive != nil {
            map["SupportArchive"] = self.supportArchive!
        }
        if self.transferAcceleration != nil {
            map["TransferAcceleration"] = self.transferAcceleration!
        }
        if self.windowsAcl != nil {
            map["WindowsAcl"] = self.windowsAcl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessBasedEnumeration"] as? Bool {
            self.accessBasedEnumeration = value
        }
        if let value = dict["BackendLimit"] as? Int32 {
            self.backendLimit = value
        }
        if let value = dict["BindIPAddr"] as? String {
            self.bindIPAddr = value
        }
        if let value = dict["Browsable"] as? Bool {
            self.browsable = value
        }
        if let value = dict["BucketInfos"] as? String {
            self.bucketInfosShrink = value
        }
        if let value = dict["BucketStub"] as? Bool {
            self.bucketStub = value
        }
        if let value = dict["BypassCacheRead"] as? Bool {
            self.bypassCacheRead = value
        }
        if let value = dict["CacheMode"] as? String {
            self.cacheMode = value
        }
        if let value = dict["ClientSideCmk"] as? String {
            self.clientSideCmk = value
        }
        if let value = dict["ClientSideEncryption"] as? Bool {
            self.clientSideEncryption = value
        }
        if let value = dict["DirectIO"] as? Bool {
            self.directIO = value
        }
        if let value = dict["DownloadLimit"] as? Int32 {
            self.downloadLimit = value
        }
        if let value = dict["FastReclaim"] as? Bool {
            self.fastReclaim = value
        }
        if let value = dict["FrontendLimit"] as? Int32 {
            self.frontendLimit = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IgnoreDelete"] as? Bool {
            self.ignoreDelete = value
        }
        if let value = dict["InPlace"] as? Bool {
            self.inPlace = value
        }
        if let value = dict["KmsRotatePeriod"] as? Int64 {
            self.kmsRotatePeriod = value
        }
        if let value = dict["LagPeriod"] as? Int64 {
            self.lagPeriod = value
        }
        if let value = dict["LocalFilePath"] as? String {
            self.localFilePath = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["NfsV4Optimization"] as? Bool {
            self.nfsV4Optimization = value
        }
        if let value = dict["OssBucketName"] as? String {
            self.ossBucketName = value
        }
        if let value = dict["OssBucketRegionId"] as? String {
            self.ossBucketRegionId = value
        }
        if let value = dict["OssBucketSsl"] as? Bool {
            self.ossBucketSsl = value
        }
        if let value = dict["OssEndpoint"] as? String {
            self.ossEndpoint = value
        }
        if let value = dict["PartialSyncPaths"] as? String {
            self.partialSyncPaths = value
        }
        if let value = dict["PathPrefix"] as? String {
            self.pathPrefix = value
        }
        if let value = dict["PollingInterval"] as? Int32 {
            self.pollingInterval = value
        }
        if let value = dict["ReadOnlyClientList"] as? String {
            self.readOnlyClientList = value
        }
        if let value = dict["ReadOnlyUserList"] as? String {
            self.readOnlyUserList = value
        }
        if let value = dict["ReadWriteClientList"] as? String {
            self.readWriteClientList = value
        }
        if let value = dict["ReadWriteUserList"] as? String {
            self.readWriteUserList = value
        }
        if let value = dict["RemoteSync"] as? Bool {
            self.remoteSync = value
        }
        if let value = dict["RemoteSyncDownload"] as? Bool {
            self.remoteSyncDownload = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerSideAlgorithm"] as? String {
            self.serverSideAlgorithm = value
        }
        if let value = dict["ServerSideCmk"] as? String {
            self.serverSideCmk = value
        }
        if let value = dict["ServerSideEncryption"] as? Bool {
            self.serverSideEncryption = value
        }
        if let value = dict["ShareProtocol"] as? String {
            self.shareProtocol = value
        }
        if let value = dict["Squash"] as? String {
            self.squash = value
        }
        if let value = dict["SupportArchive"] as? Bool {
            self.supportArchive = value
        }
        if let value = dict["TransferAcceleration"] as? Bool {
            self.transferAcceleration = value
        }
        if let value = dict["WindowsAcl"] as? Bool {
            self.windowsAcl = value
        }
    }
}

public class CreateGatewayFileShareResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CreateGatewayFileShareResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGatewayFileShareResponseBody?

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
            var model = CreateGatewayFileShareResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGatewayLoggingRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public var slsLogstore: String?

    public var slsProject: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.slsLogstore != nil {
            map["SlsLogstore"] = self.slsLogstore!
        }
        if self.slsProject != nil {
            map["SlsProject"] = self.slsProject!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SlsLogstore"] as? String {
            self.slsLogstore = value
        }
        if let value = dict["SlsProject"] as? String {
            self.slsProject = value
        }
    }
}

public class CreateGatewayLoggingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class CreateGatewayLoggingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGatewayLoggingResponseBody?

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
            var model = CreateGatewayLoggingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateGatewaySMBUserRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var password: String?

    public var securityToken: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.password != nil {
            map["Password"] = self.password!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["Password"] as? String {
            self.password = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
    }
}

public class CreateGatewaySMBUserResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class CreateGatewaySMBUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateGatewaySMBUserResponseBody?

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
            var model = CreateGatewaySMBUserResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class CreateStorageBundleRequest : Tea.TeaModel {
    public var backendBucketRegionId: String?

    public var description_: String?

    public var name: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.backendBucketRegionId != nil {
            map["BackendBucketRegionId"] = self.backendBucketRegionId!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackendBucketRegionId"] as? String {
            self.backendBucketRegionId = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class CreateStorageBundleResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var storageBundleId: String?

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
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class CreateStorageBundleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: CreateStorageBundleResponseBody?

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
            var model = CreateStorageBundleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteExpressSyncRequest : Tea.TeaModel {
    public var expressSyncId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expressSyncId != nil {
            map["ExpressSyncId"] = self.expressSyncId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpressSyncId"] as? String {
            self.expressSyncId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeleteExpressSyncResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteExpressSyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteExpressSyncResponseBody?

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
            var model = DeleteExpressSyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGatewayRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var reasonDetail: String?

    public var reasonType: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.reasonDetail != nil {
            map["ReasonDetail"] = self.reasonDetail!
        }
        if self.reasonType != nil {
            map["ReasonType"] = self.reasonType!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["ReasonDetail"] as? String {
            self.reasonDetail = value
        }
        if let value = dict["ReasonType"] as? String {
            self.reasonType = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeleteGatewayResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteGatewayResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGatewayResponseBody?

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
            var model = DeleteGatewayResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGatewayBlockVolumesRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var indexId: String?

    public var isSourceDeletion: Bool?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.isSourceDeletion != nil {
            map["IsSourceDeletion"] = self.isSourceDeletion!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["IsSourceDeletion"] as? Bool {
            self.isSourceDeletion = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeleteGatewayBlockVolumesResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteGatewayBlockVolumesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGatewayBlockVolumesResponseBody?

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
            var model = DeleteGatewayBlockVolumesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGatewayCacheDiskRequest : Tea.TeaModel {
    public var cacheId: String?

    public var gatewayId: String?

    public var localFilePath: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.cacheId != nil {
            map["CacheId"] = self.cacheId!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.localFilePath != nil {
            map["LocalFilePath"] = self.localFilePath!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["CacheId"] as? String {
            self.cacheId = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["LocalFilePath"] as? String {
            self.localFilePath = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeleteGatewayCacheDiskResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteGatewayCacheDiskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGatewayCacheDiskResponseBody?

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
            var model = DeleteGatewayCacheDiskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGatewayFileSharesRequest : Tea.TeaModel {
    public var force: Bool?

    public var gatewayId: String?

    public var indexId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.force != nil {
            map["Force"] = self.force!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Force"] as? Bool {
            self.force = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeleteGatewayFileSharesResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteGatewayFileSharesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGatewayFileSharesResponseBody?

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
            var model = DeleteGatewayFileSharesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGatewayLoggingRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeleteGatewayLoggingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteGatewayLoggingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGatewayLoggingResponseBody?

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
            var model = DeleteGatewayLoggingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteGatewaySMBUserRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
    }
}

public class DeleteGatewaySMBUserResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeleteGatewaySMBUserResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteGatewaySMBUserResponseBody?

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
            var model = DeleteGatewaySMBUserResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeleteStorageBundleRequest : Tea.TeaModel {
    public var securityToken: String?

    public var storageBundleId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
    }
}

public class DeleteStorageBundleResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DeleteStorageBundleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeleteStorageBundleResponseBody?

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
            var model = DeleteStorageBundleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DeployGatewayRequest : Tea.TeaModel {
    public var gatewayClass: String?

    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayClass != nil {
            map["GatewayClass"] = self.gatewayClass!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayClass"] as? String {
            self.gatewayClass = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DeployGatewayResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DeployGatewayResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DeployGatewayResponseBody?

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
            var model = DeployGatewayResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeAccountConfigRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeAccountConfigResponseBody : Tea.TeaModel {
    public var code: String?

    public var isSupportClientSideEncryption: Bool?

    public var isSupportElasticGatewayBeta: Bool?

    public var isSupportGatewayLogging: Bool?

    public var isSupportServerSideEncryption: Bool?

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
        if self.isSupportClientSideEncryption != nil {
            map["IsSupportClientSideEncryption"] = self.isSupportClientSideEncryption!
        }
        if self.isSupportElasticGatewayBeta != nil {
            map["IsSupportElasticGatewayBeta"] = self.isSupportElasticGatewayBeta!
        }
        if self.isSupportGatewayLogging != nil {
            map["IsSupportGatewayLogging"] = self.isSupportGatewayLogging!
        }
        if self.isSupportServerSideEncryption != nil {
            map["IsSupportServerSideEncryption"] = self.isSupportServerSideEncryption!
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
        if let value = dict["IsSupportClientSideEncryption"] as? Bool {
            self.isSupportClientSideEncryption = value
        }
        if let value = dict["IsSupportElasticGatewayBeta"] as? Bool {
            self.isSupportElasticGatewayBeta = value
        }
        if let value = dict["IsSupportGatewayLogging"] as? Bool {
            self.isSupportGatewayLogging = value
        }
        if let value = dict["IsSupportServerSideEncryption"] as? Bool {
            self.isSupportServerSideEncryption = value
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

public class DescribeAccountConfigResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeAccountConfigResponseBody?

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
            var model = DescribeAccountConfigResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeExpressSyncSharesRequest : Tea.TeaModel {
    public var expressSyncIds: String?

    public var isExternal: Bool?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expressSyncIds != nil {
            map["ExpressSyncIds"] = self.expressSyncIds!
        }
        if self.isExternal != nil {
            map["IsExternal"] = self.isExternal!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpressSyncIds"] as? String {
            self.expressSyncIds = value
        }
        if let value = dict["IsExternal"] as? Bool {
            self.isExternal = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeExpressSyncSharesResponseBody : Tea.TeaModel {
    public class Shares : Tea.TeaModel {
        public class Share : Tea.TeaModel {
            public var expressSyncId: String?

            public var expressSyncState: String?

            public var gatewayId: String?

            public var gatewayName: String?

            public var gatewayRegion: String?

            public var mnsQueue: String?

            public var shareName: String?

            public var storageBundleId: String?

            public var syncProgress: Int32?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.expressSyncId != nil {
                    map["ExpressSyncId"] = self.expressSyncId!
                }
                if self.expressSyncState != nil {
                    map["ExpressSyncState"] = self.expressSyncState!
                }
                if self.gatewayId != nil {
                    map["GatewayId"] = self.gatewayId!
                }
                if self.gatewayName != nil {
                    map["GatewayName"] = self.gatewayName!
                }
                if self.gatewayRegion != nil {
                    map["GatewayRegion"] = self.gatewayRegion!
                }
                if self.mnsQueue != nil {
                    map["MnsQueue"] = self.mnsQueue!
                }
                if self.shareName != nil {
                    map["ShareName"] = self.shareName!
                }
                if self.storageBundleId != nil {
                    map["StorageBundleId"] = self.storageBundleId!
                }
                if self.syncProgress != nil {
                    map["SyncProgress"] = self.syncProgress!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ExpressSyncId"] as? String {
                    self.expressSyncId = value
                }
                if let value = dict["ExpressSyncState"] as? String {
                    self.expressSyncState = value
                }
                if let value = dict["GatewayId"] as? String {
                    self.gatewayId = value
                }
                if let value = dict["GatewayName"] as? String {
                    self.gatewayName = value
                }
                if let value = dict["GatewayRegion"] as? String {
                    self.gatewayRegion = value
                }
                if let value = dict["MnsQueue"] as? String {
                    self.mnsQueue = value
                }
                if let value = dict["ShareName"] as? String {
                    self.shareName = value
                }
                if let value = dict["StorageBundleId"] as? String {
                    self.storageBundleId = value
                }
                if let value = dict["SyncProgress"] as? Int32 {
                    self.syncProgress = value
                }
            }
        }
        public var share: [DescribeExpressSyncSharesResponseBody.Shares.Share]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.share != nil {
                var tmp : [Any] = []
                for k in self.share! {
                    tmp.append(k.toMap())
                }
                map["Share"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Share"] as? [Any?] {
                var tmp : [DescribeExpressSyncSharesResponseBody.Shares.Share] = []
                for v in value {
                    if v != nil {
                        var model = DescribeExpressSyncSharesResponseBody.Shares.Share()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.share = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var shares: DescribeExpressSyncSharesResponseBody.Shares?

    public var success: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.shares?.validate()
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
        if self.shares != nil {
            map["Shares"] = self.shares?.toMap()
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Shares"] as? [String: Any?] {
            var model = DescribeExpressSyncSharesResponseBody.Shares()
            model.fromMap(value)
            self.shares = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeExpressSyncSharesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeExpressSyncSharesResponseBody?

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
            var model = DescribeExpressSyncSharesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeExpressSyncsRequest : Tea.TeaModel {
    public var bucketName: String?

    public var bucketPrefix: String?

    public var securityToken: String?

    public override init() {
        super.init()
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
        if self.bucketPrefix != nil {
            map["BucketPrefix"] = self.bucketPrefix!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BucketName"] as? String {
            self.bucketName = value
        }
        if let value = dict["BucketPrefix"] as? String {
            self.bucketPrefix = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeExpressSyncsResponseBody : Tea.TeaModel {
    public class ExpressSyncs : Tea.TeaModel {
        public class ExpressSync : Tea.TeaModel {
            public var bucketName: String?

            public var bucketPrefix: String?

            public var bucketRegion: String?

            public var description_: String?

            public var expressSyncId: String?

            public var mnsTopic: String?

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
                if self.bucketName != nil {
                    map["BucketName"] = self.bucketName!
                }
                if self.bucketPrefix != nil {
                    map["BucketPrefix"] = self.bucketPrefix!
                }
                if self.bucketRegion != nil {
                    map["BucketRegion"] = self.bucketRegion!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.expressSyncId != nil {
                    map["ExpressSyncId"] = self.expressSyncId!
                }
                if self.mnsTopic != nil {
                    map["MnsTopic"] = self.mnsTopic!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BucketName"] as? String {
                    self.bucketName = value
                }
                if let value = dict["BucketPrefix"] as? String {
                    self.bucketPrefix = value
                }
                if let value = dict["BucketRegion"] as? String {
                    self.bucketRegion = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["ExpressSyncId"] as? String {
                    self.expressSyncId = value
                }
                if let value = dict["MnsTopic"] as? String {
                    self.mnsTopic = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
            }
        }
        public var expressSync: [DescribeExpressSyncsResponseBody.ExpressSyncs.ExpressSync]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.expressSync != nil {
                var tmp : [Any] = []
                for k in self.expressSync! {
                    tmp.append(k.toMap())
                }
                map["ExpressSync"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ExpressSync"] as? [Any?] {
                var tmp : [DescribeExpressSyncsResponseBody.ExpressSyncs.ExpressSync] = []
                for v in value {
                    if v != nil {
                        var model = DescribeExpressSyncsResponseBody.ExpressSyncs.ExpressSync()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.expressSync = tmp
            }
        }
    }
    public var code: String?

    public var expressSyncs: DescribeExpressSyncsResponseBody.ExpressSyncs?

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
        try self.expressSyncs?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.expressSyncs != nil {
            map["ExpressSyncs"] = self.expressSyncs?.toMap()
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
        if let value = dict["ExpressSyncs"] as? [String: Any?] {
            var model = DescribeExpressSyncsResponseBody.ExpressSyncs()
            model.fromMap(value)
            self.expressSyncs = model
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

public class DescribeExpressSyncsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeExpressSyncsResponseBody?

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
            var model = DescribeExpressSyncsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayResponseBody : Tea.TeaModel {
    public class ElasticNodes : Tea.TeaModel {
        public var elasticNode: [String]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.elasticNode != nil {
                map["ElasticNode"] = self.elasticNode!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ElasticNode"] as? [String] {
                self.elasticNode = value
            }
        }
    }
    public var activatedTime: Int64?

    public var buyURL: String?

    public var capacity: Int32?

    public var category: String?

    public var code: String?

    public var commonBuyInstanceId: String?

    public var createdTime: Int64?

    public var dataLoadInterval: Int32?

    public var dataLoadType: String?

    public var description_: String?

    public var ecsInstanceId: String?

    public var elasticGateway: Bool?

    public var elasticNodes: DescribeGatewayResponseBody.ElasticNodes?

    public var expireStatus: Int32?

    public var expiredTime: Int64?

    public var gatewayClass: String?

    public var gatewayId: String?

    public var gatewayRegionId: String?

    public var gatewayType: String?

    public var gatewayVersion: String?

    public var highAvailability: Bool?

    public var innerIp: String?

    public var innerIpv6Ip: String?

    public var ip: String?

    public var isPostPaid: Bool?

    public var isReleaseAfterExpiration: Bool?

    public var lastErrorKey: String?

    public var location: String?

    public var maxThroughput: Int32?

    public var message: String?

    public var name: String?

    public var publicNetworkBandwidth: Int32?

    public var renewURL: String?

    public var requestId: String?

    public var secondaryVSwitchId: String?

    public var status: String?

    public var storageBundleId: String?

    public var success: Bool?

    public var taskId: String?

    public var type: String?

    public var untrustedEnvInstanceType: String?

    public var untrustedEnvOssEndpoint: String?

    public var vSwitchId: String?

    public var vpcId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.elasticNodes?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activatedTime != nil {
            map["ActivatedTime"] = self.activatedTime!
        }
        if self.buyURL != nil {
            map["BuyURL"] = self.buyURL!
        }
        if self.capacity != nil {
            map["Capacity"] = self.capacity!
        }
        if self.category != nil {
            map["Category"] = self.category!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.commonBuyInstanceId != nil {
            map["CommonBuyInstanceId"] = self.commonBuyInstanceId!
        }
        if self.createdTime != nil {
            map["CreatedTime"] = self.createdTime!
        }
        if self.dataLoadInterval != nil {
            map["DataLoadInterval"] = self.dataLoadInterval!
        }
        if self.dataLoadType != nil {
            map["DataLoadType"] = self.dataLoadType!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.ecsInstanceId != nil {
            map["EcsInstanceId"] = self.ecsInstanceId!
        }
        if self.elasticGateway != nil {
            map["ElasticGateway"] = self.elasticGateway!
        }
        if self.elasticNodes != nil {
            map["ElasticNodes"] = self.elasticNodes?.toMap()
        }
        if self.expireStatus != nil {
            map["ExpireStatus"] = self.expireStatus!
        }
        if self.expiredTime != nil {
            map["ExpiredTime"] = self.expiredTime!
        }
        if self.gatewayClass != nil {
            map["GatewayClass"] = self.gatewayClass!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.gatewayRegionId != nil {
            map["GatewayRegionId"] = self.gatewayRegionId!
        }
        if self.gatewayType != nil {
            map["GatewayType"] = self.gatewayType!
        }
        if self.gatewayVersion != nil {
            map["GatewayVersion"] = self.gatewayVersion!
        }
        if self.highAvailability != nil {
            map["HighAvailability"] = self.highAvailability!
        }
        if self.innerIp != nil {
            map["InnerIp"] = self.innerIp!
        }
        if self.innerIpv6Ip != nil {
            map["InnerIpv6Ip"] = self.innerIpv6Ip!
        }
        if self.ip != nil {
            map["Ip"] = self.ip!
        }
        if self.isPostPaid != nil {
            map["IsPostPaid"] = self.isPostPaid!
        }
        if self.isReleaseAfterExpiration != nil {
            map["IsReleaseAfterExpiration"] = self.isReleaseAfterExpiration!
        }
        if self.lastErrorKey != nil {
            map["LastErrorKey"] = self.lastErrorKey!
        }
        if self.location != nil {
            map["Location"] = self.location!
        }
        if self.maxThroughput != nil {
            map["MaxThroughput"] = self.maxThroughput!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.publicNetworkBandwidth != nil {
            map["PublicNetworkBandwidth"] = self.publicNetworkBandwidth!
        }
        if self.renewURL != nil {
            map["RenewURL"] = self.renewURL!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.secondaryVSwitchId != nil {
            map["SecondaryVSwitchId"] = self.secondaryVSwitchId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        if self.untrustedEnvInstanceType != nil {
            map["UntrustedEnvInstanceType"] = self.untrustedEnvInstanceType!
        }
        if self.untrustedEnvOssEndpoint != nil {
            map["UntrustedEnvOssEndpoint"] = self.untrustedEnvOssEndpoint!
        }
        if self.vSwitchId != nil {
            map["VSwitchId"] = self.vSwitchId!
        }
        if self.vpcId != nil {
            map["VpcId"] = self.vpcId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ActivatedTime"] as? Int64 {
            self.activatedTime = value
        }
        if let value = dict["BuyURL"] as? String {
            self.buyURL = value
        }
        if let value = dict["Capacity"] as? Int32 {
            self.capacity = value
        }
        if let value = dict["Category"] as? String {
            self.category = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["CommonBuyInstanceId"] as? String {
            self.commonBuyInstanceId = value
        }
        if let value = dict["CreatedTime"] as? Int64 {
            self.createdTime = value
        }
        if let value = dict["DataLoadInterval"] as? Int32 {
            self.dataLoadInterval = value
        }
        if let value = dict["DataLoadType"] as? String {
            self.dataLoadType = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["EcsInstanceId"] as? String {
            self.ecsInstanceId = value
        }
        if let value = dict["ElasticGateway"] as? Bool {
            self.elasticGateway = value
        }
        if let value = dict["ElasticNodes"] as? [String: Any?] {
            var model = DescribeGatewayResponseBody.ElasticNodes()
            model.fromMap(value)
            self.elasticNodes = model
        }
        if let value = dict["ExpireStatus"] as? Int32 {
            self.expireStatus = value
        }
        if let value = dict["ExpiredTime"] as? Int64 {
            self.expiredTime = value
        }
        if let value = dict["GatewayClass"] as? String {
            self.gatewayClass = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["GatewayRegionId"] as? String {
            self.gatewayRegionId = value
        }
        if let value = dict["GatewayType"] as? String {
            self.gatewayType = value
        }
        if let value = dict["GatewayVersion"] as? String {
            self.gatewayVersion = value
        }
        if let value = dict["HighAvailability"] as? Bool {
            self.highAvailability = value
        }
        if let value = dict["InnerIp"] as? String {
            self.innerIp = value
        }
        if let value = dict["InnerIpv6Ip"] as? String {
            self.innerIpv6Ip = value
        }
        if let value = dict["Ip"] as? String {
            self.ip = value
        }
        if let value = dict["IsPostPaid"] as? Bool {
            self.isPostPaid = value
        }
        if let value = dict["IsReleaseAfterExpiration"] as? Bool {
            self.isReleaseAfterExpiration = value
        }
        if let value = dict["LastErrorKey"] as? String {
            self.lastErrorKey = value
        }
        if let value = dict["Location"] as? String {
            self.location = value
        }
        if let value = dict["MaxThroughput"] as? Int32 {
            self.maxThroughput = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["PublicNetworkBandwidth"] as? Int32 {
            self.publicNetworkBandwidth = value
        }
        if let value = dict["RenewURL"] as? String {
            self.renewURL = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecondaryVSwitchId"] as? String {
            self.secondaryVSwitchId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
        if let value = dict["UntrustedEnvInstanceType"] as? String {
            self.untrustedEnvInstanceType = value
        }
        if let value = dict["UntrustedEnvOssEndpoint"] as? String {
            self.untrustedEnvOssEndpoint = value
        }
        if let value = dict["VSwitchId"] as? String {
            self.vSwitchId = value
        }
        if let value = dict["VpcId"] as? String {
            self.vpcId = value
        }
    }
}

public class DescribeGatewayResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayResponseBody?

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
            var model = DescribeGatewayResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayADInfoRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayADInfoResponseBody : Tea.TeaModel {
    public var code: String?

    public var domainName: String?

    public var isEnabled: Bool?

    public var message: String?

    public var requestId: String?

    public var serverIp: String?

    public var success: Bool?

    public var username: String?

    public override init() {
        super.init()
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
        if self.domainName != nil {
            map["DomainName"] = self.domainName!
        }
        if self.isEnabled != nil {
            map["IsEnabled"] = self.isEnabled!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.serverIp != nil {
            map["ServerIp"] = self.serverIp!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["DomainName"] as? String {
            self.domainName = value
        }
        if let value = dict["IsEnabled"] as? Bool {
            self.isEnabled = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["ServerIp"] as? String {
            self.serverIp = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
    }
}

public class DescribeGatewayADInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayADInfoResponseBody?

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
            var model = DescribeGatewayADInfoResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayBlockVolumesRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var indexId: String?

    public var refresh: Bool?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.refresh != nil {
            map["Refresh"] = self.refresh!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["Refresh"] as? Bool {
            self.refresh = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayBlockVolumesResponseBody : Tea.TeaModel {
    public class BlockVolumes : Tea.TeaModel {
        public class BlockVolume : Tea.TeaModel {
            public var address: String?

            public var cacheMode: String?

            public var chapEnabled: Bool?

            public var chapInUser: String?

            public var chunkSize: Int32?

            public var diskId: String?

            public var diskType: String?

            public var enabled: Bool?

            public var indexId: String?

            public var localPath: String?

            public var lunId: Int32?

            public var name: String?

            public var ossBucketName: String?

            public var ossBucketRegionId: String?

            public var ossBucketSsl: Bool?

            public var ossEndpoint: String?

            public var port: Int32?

            public var protocol_: String?

            public var size: Int64?

            public var state: String?

            public var status: Int32?

            public var target: String?

            public var totalDownload: Int64?

            public var totalUpload: Int64?

            public var volumeState: Int32?

            public override init() {
                super.init()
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
                if self.cacheMode != nil {
                    map["CacheMode"] = self.cacheMode!
                }
                if self.chapEnabled != nil {
                    map["ChapEnabled"] = self.chapEnabled!
                }
                if self.chapInUser != nil {
                    map["ChapInUser"] = self.chapInUser!
                }
                if self.chunkSize != nil {
                    map["ChunkSize"] = self.chunkSize!
                }
                if self.diskId != nil {
                    map["DiskId"] = self.diskId!
                }
                if self.diskType != nil {
                    map["DiskType"] = self.diskType!
                }
                if self.enabled != nil {
                    map["Enabled"] = self.enabled!
                }
                if self.indexId != nil {
                    map["IndexId"] = self.indexId!
                }
                if self.localPath != nil {
                    map["LocalPath"] = self.localPath!
                }
                if self.lunId != nil {
                    map["LunId"] = self.lunId!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.ossBucketName != nil {
                    map["OssBucketName"] = self.ossBucketName!
                }
                if self.ossBucketRegionId != nil {
                    map["OssBucketRegionId"] = self.ossBucketRegionId!
                }
                if self.ossBucketSsl != nil {
                    map["OssBucketSsl"] = self.ossBucketSsl!
                }
                if self.ossEndpoint != nil {
                    map["OssEndpoint"] = self.ossEndpoint!
                }
                if self.port != nil {
                    map["Port"] = self.port!
                }
                if self.protocol_ != nil {
                    map["Protocol"] = self.protocol_!
                }
                if self.size != nil {
                    map["Size"] = self.size!
                }
                if self.state != nil {
                    map["State"] = self.state!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.target != nil {
                    map["Target"] = self.target!
                }
                if self.totalDownload != nil {
                    map["TotalDownload"] = self.totalDownload!
                }
                if self.totalUpload != nil {
                    map["TotalUpload"] = self.totalUpload!
                }
                if self.volumeState != nil {
                    map["VolumeState"] = self.volumeState!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Address"] as? String {
                    self.address = value
                }
                if let value = dict["CacheMode"] as? String {
                    self.cacheMode = value
                }
                if let value = dict["ChapEnabled"] as? Bool {
                    self.chapEnabled = value
                }
                if let value = dict["ChapInUser"] as? String {
                    self.chapInUser = value
                }
                if let value = dict["ChunkSize"] as? Int32 {
                    self.chunkSize = value
                }
                if let value = dict["DiskId"] as? String {
                    self.diskId = value
                }
                if let value = dict["DiskType"] as? String {
                    self.diskType = value
                }
                if let value = dict["Enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["IndexId"] as? String {
                    self.indexId = value
                }
                if let value = dict["LocalPath"] as? String {
                    self.localPath = value
                }
                if let value = dict["LunId"] as? Int32 {
                    self.lunId = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["OssBucketName"] as? String {
                    self.ossBucketName = value
                }
                if let value = dict["OssBucketRegionId"] as? String {
                    self.ossBucketRegionId = value
                }
                if let value = dict["OssBucketSsl"] as? Bool {
                    self.ossBucketSsl = value
                }
                if let value = dict["OssEndpoint"] as? String {
                    self.ossEndpoint = value
                }
                if let value = dict["Port"] as? Int32 {
                    self.port = value
                }
                if let value = dict["Protocol"] as? String {
                    self.protocol_ = value
                }
                if let value = dict["Size"] as? Int64 {
                    self.size = value
                }
                if let value = dict["State"] as? String {
                    self.state = value
                }
                if let value = dict["Status"] as? Int32 {
                    self.status = value
                }
                if let value = dict["Target"] as? String {
                    self.target = value
                }
                if let value = dict["TotalDownload"] as? Int64 {
                    self.totalDownload = value
                }
                if let value = dict["TotalUpload"] as? Int64 {
                    self.totalUpload = value
                }
                if let value = dict["VolumeState"] as? Int32 {
                    self.volumeState = value
                }
            }
        }
        public var blockVolume: [DescribeGatewayBlockVolumesResponseBody.BlockVolumes.BlockVolume]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.blockVolume != nil {
                var tmp : [Any] = []
                for k in self.blockVolume! {
                    tmp.append(k.toMap())
                }
                map["BlockVolume"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["BlockVolume"] as? [Any?] {
                var tmp : [DescribeGatewayBlockVolumesResponseBody.BlockVolumes.BlockVolume] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewayBlockVolumesResponseBody.BlockVolumes.BlockVolume()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.blockVolume = tmp
            }
        }
    }
    public var blockVolumes: DescribeGatewayBlockVolumesResponseBody.BlockVolumes?

    public var code: String?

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
        try self.blockVolumes?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.blockVolumes != nil {
            map["BlockVolumes"] = self.blockVolumes?.toMap()
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if let value = dict["BlockVolumes"] as? [String: Any?] {
            var model = DescribeGatewayBlockVolumesResponseBody.BlockVolumes()
            model.fromMap(value)
            self.blockVolumes = model
        }
        if let value = dict["Code"] as? String {
            self.code = value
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

public class DescribeGatewayBlockVolumesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayBlockVolumesResponseBody?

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
            var model = DescribeGatewayBlockVolumesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayCachesRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayCachesResponseBody : Tea.TeaModel {
    public class Caches : Tea.TeaModel {
        public class Cache : Tea.TeaModel {
            public var buyURL: String?

            public var cacheId: String?

            public var cacheType: String?

            public var expireStatus: Int32?

            public var expiredTime: Int64?

            public var iops: Int64?

            public var isDirectExpand: String?

            public var isNoPartition: Bool?

            public var isUsed: Bool?

            public var localFilePath: String?

            public var performanceLevel: String?

            public var renewURL: String?

            public var sizeInGB: Int64?

            public var subscriptionInstanceId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.buyURL != nil {
                    map["BuyURL"] = self.buyURL!
                }
                if self.cacheId != nil {
                    map["CacheId"] = self.cacheId!
                }
                if self.cacheType != nil {
                    map["CacheType"] = self.cacheType!
                }
                if self.expireStatus != nil {
                    map["ExpireStatus"] = self.expireStatus!
                }
                if self.expiredTime != nil {
                    map["ExpiredTime"] = self.expiredTime!
                }
                if self.iops != nil {
                    map["Iops"] = self.iops!
                }
                if self.isDirectExpand != nil {
                    map["IsDirectExpand"] = self.isDirectExpand!
                }
                if self.isNoPartition != nil {
                    map["IsNoPartition"] = self.isNoPartition!
                }
                if self.isUsed != nil {
                    map["IsUsed"] = self.isUsed!
                }
                if self.localFilePath != nil {
                    map["LocalFilePath"] = self.localFilePath!
                }
                if self.performanceLevel != nil {
                    map["PerformanceLevel"] = self.performanceLevel!
                }
                if self.renewURL != nil {
                    map["RenewURL"] = self.renewURL!
                }
                if self.sizeInGB != nil {
                    map["SizeInGB"] = self.sizeInGB!
                }
                if self.subscriptionInstanceId != nil {
                    map["SubscriptionInstanceId"] = self.subscriptionInstanceId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BuyURL"] as? String {
                    self.buyURL = value
                }
                if let value = dict["CacheId"] as? String {
                    self.cacheId = value
                }
                if let value = dict["CacheType"] as? String {
                    self.cacheType = value
                }
                if let value = dict["ExpireStatus"] as? Int32 {
                    self.expireStatus = value
                }
                if let value = dict["ExpiredTime"] as? Int64 {
                    self.expiredTime = value
                }
                if let value = dict["Iops"] as? Int64 {
                    self.iops = value
                }
                if let value = dict["IsDirectExpand"] as? String {
                    self.isDirectExpand = value
                }
                if let value = dict["IsNoPartition"] as? Bool {
                    self.isNoPartition = value
                }
                if let value = dict["IsUsed"] as? Bool {
                    self.isUsed = value
                }
                if let value = dict["LocalFilePath"] as? String {
                    self.localFilePath = value
                }
                if let value = dict["PerformanceLevel"] as? String {
                    self.performanceLevel = value
                }
                if let value = dict["RenewURL"] as? String {
                    self.renewURL = value
                }
                if let value = dict["SizeInGB"] as? Int64 {
                    self.sizeInGB = value
                }
                if let value = dict["SubscriptionInstanceId"] as? String {
                    self.subscriptionInstanceId = value
                }
            }
        }
        public var cache: [DescribeGatewayCachesResponseBody.Caches.Cache]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.cache != nil {
                var tmp : [Any] = []
                for k in self.cache! {
                    tmp.append(k.toMap())
                }
                map["Cache"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Cache"] as? [Any?] {
                var tmp : [DescribeGatewayCachesResponseBody.Caches.Cache] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewayCachesResponseBody.Caches.Cache()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.cache = tmp
            }
        }
    }
    public var caches: DescribeGatewayCachesResponseBody.Caches?

    public var code: String?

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
        try self.caches?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.caches != nil {
            map["Caches"] = self.caches?.toMap()
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if let value = dict["Caches"] as? [String: Any?] {
            var model = DescribeGatewayCachesResponseBody.Caches()
            model.fromMap(value)
            self.caches = model
        }
        if let value = dict["Code"] as? String {
            self.code = value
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

public class DescribeGatewayCachesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayCachesResponseBody?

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
            var model = DescribeGatewayCachesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayCategoriesRequest : Tea.TeaModel {
    public var gatewayLocation: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayLocation != nil {
            map["GatewayLocation"] = self.gatewayLocation!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayLocation"] as? String {
            self.gatewayLocation = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayCategoriesResponseBody : Tea.TeaModel {
    public var categories: String?

    public var code: String?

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
        if self.categories != nil {
            map["Categories"] = self.categories!
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if let value = dict["Categories"] as? String {
            self.categories = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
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

public class DescribeGatewayCategoriesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayCategoriesResponseBody?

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
            var model = DescribeGatewayCategoriesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayClassesRequest : Tea.TeaModel {
    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayClassesResponseBody : Tea.TeaModel {
    public var classes: String?

    public var code: String?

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
        if self.classes != nil {
            map["Classes"] = self.classes!
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if let value = dict["Classes"] as? String {
            self.classes = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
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

public class DescribeGatewayClassesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayClassesResponseBody?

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
            var model = DescribeGatewayClassesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayDNSRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayDNSResponseBody : Tea.TeaModel {
    public var code: String?

    public var dnsServer: String?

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
        if self.dnsServer != nil {
            map["DnsServer"] = self.dnsServer!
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
        if let value = dict["DnsServer"] as? String {
            self.dnsServer = value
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

public class DescribeGatewayDNSResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayDNSResponseBody?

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
            var model = DescribeGatewayDNSResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayFileSharesRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var indexId: String?

    public var refresh: Bool?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.refresh != nil {
            map["Refresh"] = self.refresh!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["Refresh"] as? Bool {
            self.refresh = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayFileSharesResponseBody : Tea.TeaModel {
    public class FileShares : Tea.TeaModel {
        public class FileShare : Tea.TeaModel {
            public var accessBasedEnumeration: Bool?

            public var activeMessages: Int64?

            public var address: String?

            public var beLimit: Int32?

            public var bindIPAddr: String?

            public var browsable: Bool?

            public var bucketInfos: String?

            public var bucketsStub: Bool?

            public var bypassCacheRead: Bool?

            public var cacheMode: String?

            public var clientSideCmk: String?

            public var clientSideEncryption: Bool?

            public var directIO: Bool?

            public var diskId: String?

            public var diskType: String?

            public var downloadLimit: Int32?

            public var downloadQueue: Int64?

            public var downloadRate: Int64?

            public var enabled: Bool?

            public var expressSyncId: String?

            public var fastReclaim: Bool?

            public var feLimit: Int32?

            public var fileNumLimit: Int64?

            public var fsSizeLimit: Int64?

            public var highWatermark: Int32?

            public var ignoreDelete: Bool?

            public var inPlace: Bool?

            public var inRate: Int64?

            public var indexId: String?

            public var kmsRotatePeriod: String?

            public var lagPeriod: Int64?

            public var localPath: String?

            public var lowWatermark: Int32?

            public var mnsHealth: String?

            public var name: String?

            public var nfsV4Optimization: Bool?

            public var noPartition: Bool?

            public var obsoleteBuckets: String?

            public var ossBucketName: String?

            public var ossBucketRegionId: String?

            public var ossBucketSsl: Bool?

            public var ossEndpoint: String?

            public var ossHealth: String?

            public var ossUsed: Int64?

            public var outRate: Int64?

            public var partialSyncPaths: String?

            public var pathPrefix: String?

            public var pollingInterval: Int32?

            public var protocol_: String?

            public var remainingMetaSpace: Int64?

            public var remoteSync: Bool?

            public var remoteSyncDownload: Bool?

            public var roClientList: String?

            public var roUserList: String?

            public var rwClientList: String?

            public var rwUserList: String?

            public var serverSideAlgorithm: String?

            public var serverSideCmk: String?

            public var serverSideEncryption: Bool?

            public var size: Int64?

            public var squash: String?

            public var state: String?

            public var status: String?

            public var supportArchive: Bool?

            public var syncProgress: Int32?

            public var throttling: Bool?

            public var totalDownload: Int64?

            public var totalUpload: Int64?

            public var transferAcceleration: Bool?

            public var uploadQueue: Int64?

            public var used: Int64?

            public var windowsAcl: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.accessBasedEnumeration != nil {
                    map["AccessBasedEnumeration"] = self.accessBasedEnumeration!
                }
                if self.activeMessages != nil {
                    map["ActiveMessages"] = self.activeMessages!
                }
                if self.address != nil {
                    map["Address"] = self.address!
                }
                if self.beLimit != nil {
                    map["BeLimit"] = self.beLimit!
                }
                if self.bindIPAddr != nil {
                    map["BindIPAddr"] = self.bindIPAddr!
                }
                if self.browsable != nil {
                    map["Browsable"] = self.browsable!
                }
                if self.bucketInfos != nil {
                    map["BucketInfos"] = self.bucketInfos!
                }
                if self.bucketsStub != nil {
                    map["BucketsStub"] = self.bucketsStub!
                }
                if self.bypassCacheRead != nil {
                    map["BypassCacheRead"] = self.bypassCacheRead!
                }
                if self.cacheMode != nil {
                    map["CacheMode"] = self.cacheMode!
                }
                if self.clientSideCmk != nil {
                    map["ClientSideCmk"] = self.clientSideCmk!
                }
                if self.clientSideEncryption != nil {
                    map["ClientSideEncryption"] = self.clientSideEncryption!
                }
                if self.directIO != nil {
                    map["DirectIO"] = self.directIO!
                }
                if self.diskId != nil {
                    map["DiskId"] = self.diskId!
                }
                if self.diskType != nil {
                    map["DiskType"] = self.diskType!
                }
                if self.downloadLimit != nil {
                    map["DownloadLimit"] = self.downloadLimit!
                }
                if self.downloadQueue != nil {
                    map["DownloadQueue"] = self.downloadQueue!
                }
                if self.downloadRate != nil {
                    map["DownloadRate"] = self.downloadRate!
                }
                if self.enabled != nil {
                    map["Enabled"] = self.enabled!
                }
                if self.expressSyncId != nil {
                    map["ExpressSyncId"] = self.expressSyncId!
                }
                if self.fastReclaim != nil {
                    map["FastReclaim"] = self.fastReclaim!
                }
                if self.feLimit != nil {
                    map["FeLimit"] = self.feLimit!
                }
                if self.fileNumLimit != nil {
                    map["FileNumLimit"] = self.fileNumLimit!
                }
                if self.fsSizeLimit != nil {
                    map["FsSizeLimit"] = self.fsSizeLimit!
                }
                if self.highWatermark != nil {
                    map["HighWatermark"] = self.highWatermark!
                }
                if self.ignoreDelete != nil {
                    map["IgnoreDelete"] = self.ignoreDelete!
                }
                if self.inPlace != nil {
                    map["InPlace"] = self.inPlace!
                }
                if self.inRate != nil {
                    map["InRate"] = self.inRate!
                }
                if self.indexId != nil {
                    map["IndexId"] = self.indexId!
                }
                if self.kmsRotatePeriod != nil {
                    map["KmsRotatePeriod"] = self.kmsRotatePeriod!
                }
                if self.lagPeriod != nil {
                    map["LagPeriod"] = self.lagPeriod!
                }
                if self.localPath != nil {
                    map["LocalPath"] = self.localPath!
                }
                if self.lowWatermark != nil {
                    map["LowWatermark"] = self.lowWatermark!
                }
                if self.mnsHealth != nil {
                    map["MnsHealth"] = self.mnsHealth!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.nfsV4Optimization != nil {
                    map["NfsV4Optimization"] = self.nfsV4Optimization!
                }
                if self.noPartition != nil {
                    map["NoPartition"] = self.noPartition!
                }
                if self.obsoleteBuckets != nil {
                    map["ObsoleteBuckets"] = self.obsoleteBuckets!
                }
                if self.ossBucketName != nil {
                    map["OssBucketName"] = self.ossBucketName!
                }
                if self.ossBucketRegionId != nil {
                    map["OssBucketRegionId"] = self.ossBucketRegionId!
                }
                if self.ossBucketSsl != nil {
                    map["OssBucketSsl"] = self.ossBucketSsl!
                }
                if self.ossEndpoint != nil {
                    map["OssEndpoint"] = self.ossEndpoint!
                }
                if self.ossHealth != nil {
                    map["OssHealth"] = self.ossHealth!
                }
                if self.ossUsed != nil {
                    map["OssUsed"] = self.ossUsed!
                }
                if self.outRate != nil {
                    map["OutRate"] = self.outRate!
                }
                if self.partialSyncPaths != nil {
                    map["PartialSyncPaths"] = self.partialSyncPaths!
                }
                if self.pathPrefix != nil {
                    map["PathPrefix"] = self.pathPrefix!
                }
                if self.pollingInterval != nil {
                    map["PollingInterval"] = self.pollingInterval!
                }
                if self.protocol_ != nil {
                    map["Protocol"] = self.protocol_!
                }
                if self.remainingMetaSpace != nil {
                    map["RemainingMetaSpace"] = self.remainingMetaSpace!
                }
                if self.remoteSync != nil {
                    map["RemoteSync"] = self.remoteSync!
                }
                if self.remoteSyncDownload != nil {
                    map["RemoteSyncDownload"] = self.remoteSyncDownload!
                }
                if self.roClientList != nil {
                    map["RoClientList"] = self.roClientList!
                }
                if self.roUserList != nil {
                    map["RoUserList"] = self.roUserList!
                }
                if self.rwClientList != nil {
                    map["RwClientList"] = self.rwClientList!
                }
                if self.rwUserList != nil {
                    map["RwUserList"] = self.rwUserList!
                }
                if self.serverSideAlgorithm != nil {
                    map["ServerSideAlgorithm"] = self.serverSideAlgorithm!
                }
                if self.serverSideCmk != nil {
                    map["ServerSideCmk"] = self.serverSideCmk!
                }
                if self.serverSideEncryption != nil {
                    map["ServerSideEncryption"] = self.serverSideEncryption!
                }
                if self.size != nil {
                    map["Size"] = self.size!
                }
                if self.squash != nil {
                    map["Squash"] = self.squash!
                }
                if self.state != nil {
                    map["State"] = self.state!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.supportArchive != nil {
                    map["SupportArchive"] = self.supportArchive!
                }
                if self.syncProgress != nil {
                    map["SyncProgress"] = self.syncProgress!
                }
                if self.throttling != nil {
                    map["Throttling"] = self.throttling!
                }
                if self.totalDownload != nil {
                    map["TotalDownload"] = self.totalDownload!
                }
                if self.totalUpload != nil {
                    map["TotalUpload"] = self.totalUpload!
                }
                if self.transferAcceleration != nil {
                    map["TransferAcceleration"] = self.transferAcceleration!
                }
                if self.uploadQueue != nil {
                    map["UploadQueue"] = self.uploadQueue!
                }
                if self.used != nil {
                    map["Used"] = self.used!
                }
                if self.windowsAcl != nil {
                    map["WindowsAcl"] = self.windowsAcl!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["AccessBasedEnumeration"] as? Bool {
                    self.accessBasedEnumeration = value
                }
                if let value = dict["ActiveMessages"] as? Int64 {
                    self.activeMessages = value
                }
                if let value = dict["Address"] as? String {
                    self.address = value
                }
                if let value = dict["BeLimit"] as? Int32 {
                    self.beLimit = value
                }
                if let value = dict["BindIPAddr"] as? String {
                    self.bindIPAddr = value
                }
                if let value = dict["Browsable"] as? Bool {
                    self.browsable = value
                }
                if let value = dict["BucketInfos"] as? String {
                    self.bucketInfos = value
                }
                if let value = dict["BucketsStub"] as? Bool {
                    self.bucketsStub = value
                }
                if let value = dict["BypassCacheRead"] as? Bool {
                    self.bypassCacheRead = value
                }
                if let value = dict["CacheMode"] as? String {
                    self.cacheMode = value
                }
                if let value = dict["ClientSideCmk"] as? String {
                    self.clientSideCmk = value
                }
                if let value = dict["ClientSideEncryption"] as? Bool {
                    self.clientSideEncryption = value
                }
                if let value = dict["DirectIO"] as? Bool {
                    self.directIO = value
                }
                if let value = dict["DiskId"] as? String {
                    self.diskId = value
                }
                if let value = dict["DiskType"] as? String {
                    self.diskType = value
                }
                if let value = dict["DownloadLimit"] as? Int32 {
                    self.downloadLimit = value
                }
                if let value = dict["DownloadQueue"] as? Int64 {
                    self.downloadQueue = value
                }
                if let value = dict["DownloadRate"] as? Int64 {
                    self.downloadRate = value
                }
                if let value = dict["Enabled"] as? Bool {
                    self.enabled = value
                }
                if let value = dict["ExpressSyncId"] as? String {
                    self.expressSyncId = value
                }
                if let value = dict["FastReclaim"] as? Bool {
                    self.fastReclaim = value
                }
                if let value = dict["FeLimit"] as? Int32 {
                    self.feLimit = value
                }
                if let value = dict["FileNumLimit"] as? Int64 {
                    self.fileNumLimit = value
                }
                if let value = dict["FsSizeLimit"] as? Int64 {
                    self.fsSizeLimit = value
                }
                if let value = dict["HighWatermark"] as? Int32 {
                    self.highWatermark = value
                }
                if let value = dict["IgnoreDelete"] as? Bool {
                    self.ignoreDelete = value
                }
                if let value = dict["InPlace"] as? Bool {
                    self.inPlace = value
                }
                if let value = dict["InRate"] as? Int64 {
                    self.inRate = value
                }
                if let value = dict["IndexId"] as? String {
                    self.indexId = value
                }
                if let value = dict["KmsRotatePeriod"] as? String {
                    self.kmsRotatePeriod = value
                }
                if let value = dict["LagPeriod"] as? Int64 {
                    self.lagPeriod = value
                }
                if let value = dict["LocalPath"] as? String {
                    self.localPath = value
                }
                if let value = dict["LowWatermark"] as? Int32 {
                    self.lowWatermark = value
                }
                if let value = dict["MnsHealth"] as? String {
                    self.mnsHealth = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["NfsV4Optimization"] as? Bool {
                    self.nfsV4Optimization = value
                }
                if let value = dict["NoPartition"] as? Bool {
                    self.noPartition = value
                }
                if let value = dict["ObsoleteBuckets"] as? String {
                    self.obsoleteBuckets = value
                }
                if let value = dict["OssBucketName"] as? String {
                    self.ossBucketName = value
                }
                if let value = dict["OssBucketRegionId"] as? String {
                    self.ossBucketRegionId = value
                }
                if let value = dict["OssBucketSsl"] as? Bool {
                    self.ossBucketSsl = value
                }
                if let value = dict["OssEndpoint"] as? String {
                    self.ossEndpoint = value
                }
                if let value = dict["OssHealth"] as? String {
                    self.ossHealth = value
                }
                if let value = dict["OssUsed"] as? Int64 {
                    self.ossUsed = value
                }
                if let value = dict["OutRate"] as? Int64 {
                    self.outRate = value
                }
                if let value = dict["PartialSyncPaths"] as? String {
                    self.partialSyncPaths = value
                }
                if let value = dict["PathPrefix"] as? String {
                    self.pathPrefix = value
                }
                if let value = dict["PollingInterval"] as? Int32 {
                    self.pollingInterval = value
                }
                if let value = dict["Protocol"] as? String {
                    self.protocol_ = value
                }
                if let value = dict["RemainingMetaSpace"] as? Int64 {
                    self.remainingMetaSpace = value
                }
                if let value = dict["RemoteSync"] as? Bool {
                    self.remoteSync = value
                }
                if let value = dict["RemoteSyncDownload"] as? Bool {
                    self.remoteSyncDownload = value
                }
                if let value = dict["RoClientList"] as? String {
                    self.roClientList = value
                }
                if let value = dict["RoUserList"] as? String {
                    self.roUserList = value
                }
                if let value = dict["RwClientList"] as? String {
                    self.rwClientList = value
                }
                if let value = dict["RwUserList"] as? String {
                    self.rwUserList = value
                }
                if let value = dict["ServerSideAlgorithm"] as? String {
                    self.serverSideAlgorithm = value
                }
                if let value = dict["ServerSideCmk"] as? String {
                    self.serverSideCmk = value
                }
                if let value = dict["ServerSideEncryption"] as? Bool {
                    self.serverSideEncryption = value
                }
                if let value = dict["Size"] as? Int64 {
                    self.size = value
                }
                if let value = dict["Squash"] as? String {
                    self.squash = value
                }
                if let value = dict["State"] as? String {
                    self.state = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["SupportArchive"] as? Bool {
                    self.supportArchive = value
                }
                if let value = dict["SyncProgress"] as? Int32 {
                    self.syncProgress = value
                }
                if let value = dict["Throttling"] as? Bool {
                    self.throttling = value
                }
                if let value = dict["TotalDownload"] as? Int64 {
                    self.totalDownload = value
                }
                if let value = dict["TotalUpload"] as? Int64 {
                    self.totalUpload = value
                }
                if let value = dict["TransferAcceleration"] as? Bool {
                    self.transferAcceleration = value
                }
                if let value = dict["UploadQueue"] as? Int64 {
                    self.uploadQueue = value
                }
                if let value = dict["Used"] as? Int64 {
                    self.used = value
                }
                if let value = dict["WindowsAcl"] as? Bool {
                    self.windowsAcl = value
                }
            }
        }
        public var fileShare: [DescribeGatewayFileSharesResponseBody.FileShares.FileShare]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.fileShare != nil {
                var tmp : [Any] = []
                for k in self.fileShare! {
                    tmp.append(k.toMap())
                }
                map["FileShare"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["FileShare"] as? [Any?] {
                var tmp : [DescribeGatewayFileSharesResponseBody.FileShares.FileShare] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewayFileSharesResponseBody.FileShares.FileShare()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.fileShare = tmp
            }
        }
    }
    public var code: String?

    public var fileShares: DescribeGatewayFileSharesResponseBody.FileShares?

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
        try self.fileShares?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.fileShares != nil {
            map["FileShares"] = self.fileShares?.toMap()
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
        if let value = dict["FileShares"] as? [String: Any?] {
            var model = DescribeGatewayFileSharesResponseBody.FileShares()
            model.fromMap(value)
            self.fileShares = model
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

public class DescribeGatewayFileSharesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayFileSharesResponseBody?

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
            var model = DescribeGatewayFileSharesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayFileStatusRequest : Tea.TeaModel {
    public var filePath: String?

    public var gatewayId: String?

    public var indexId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.filePath != nil {
            map["FilePath"] = self.filePath!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FilePath"] as? String {
            self.filePath = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayFileStatusResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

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
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if let value = dict["Status"] as? String {
            self.status = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeGatewayFileStatusResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayFileStatusResponseBody?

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
            var model = DescribeGatewayFileStatusResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayImagesRequest : Tea.TeaModel {
    public var securityToken: String?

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
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.type != nil {
            map["Type"] = self.type!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Type"] as? String {
            self.type = value
        }
    }
}

public class DescribeGatewayImagesResponseBody : Tea.TeaModel {
    public class Images : Tea.TeaModel {
        public class Image : Tea.TeaModel {
            public var description_: String?

            public var MD5: String?

            public var modifiedDate: String?

            public var name: String?

            public var size: Int64?

            public var title: String?

            public var type: String?

            public var url: String?

            public var version: String?

            public override init() {
                super.init()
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
                if self.MD5 != nil {
                    map["MD5"] = self.MD5!
                }
                if self.modifiedDate != nil {
                    map["ModifiedDate"] = self.modifiedDate!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.size != nil {
                    map["Size"] = self.size!
                }
                if self.title != nil {
                    map["Title"] = self.title!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                if self.url != nil {
                    map["Url"] = self.url!
                }
                if self.version != nil {
                    map["Version"] = self.version!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["MD5"] as? String {
                    self.MD5 = value
                }
                if let value = dict["ModifiedDate"] as? String {
                    self.modifiedDate = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Size"] as? Int64 {
                    self.size = value
                }
                if let value = dict["Title"] as? String {
                    self.title = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
                if let value = dict["Url"] as? String {
                    self.url = value
                }
                if let value = dict["Version"] as? String {
                    self.version = value
                }
            }
        }
        public var image: [DescribeGatewayImagesResponseBody.Images.Image]?

        public override init() {
            super.init()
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
                var tmp : [Any] = []
                for k in self.image! {
                    tmp.append(k.toMap())
                }
                map["Image"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Image"] as? [Any?] {
                var tmp : [DescribeGatewayImagesResponseBody.Images.Image] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewayImagesResponseBody.Images.Image()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.image = tmp
            }
        }
    }
    public var code: String?

    public var images: DescribeGatewayImagesResponseBody.Images?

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
        try self.images?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.images != nil {
            map["Images"] = self.images?.toMap()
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
        if let value = dict["Images"] as? [String: Any?] {
            var model = DescribeGatewayImagesResponseBody.Images()
            model.fromMap(value)
            self.images = model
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

public class DescribeGatewayImagesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayImagesResponseBody?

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
            var model = DescribeGatewayImagesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayLocationsRequest : Tea.TeaModel {
    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayLocationsResponseBody : Tea.TeaModel {
    public var code: String?

    public var locations: String?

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
        if self.locations != nil {
            map["Locations"] = self.locations!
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
        if let value = dict["Locations"] as? String {
            self.locations = value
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

public class DescribeGatewayLocationsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayLocationsResponseBody?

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
            var model = DescribeGatewayLocationsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayLoggingRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayLoggingResponseBody : Tea.TeaModel {
    public var code: String?

    public var gatewayLoggingStatus: String?

    public var message: String?

    public var requestId: String?

    public var slsLogstore: String?

    public var slsProject: String?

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
        if self.gatewayLoggingStatus != nil {
            map["GatewayLoggingStatus"] = self.gatewayLoggingStatus!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.slsLogstore != nil {
            map["SlsLogstore"] = self.slsLogstore!
        }
        if self.slsProject != nil {
            map["SlsProject"] = self.slsProject!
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
        if let value = dict["GatewayLoggingStatus"] as? String {
            self.gatewayLoggingStatus = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SlsLogstore"] as? String {
            self.slsLogstore = value
        }
        if let value = dict["SlsProject"] as? String {
            self.slsProject = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeGatewayLoggingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayLoggingResponseBody?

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
            var model = DescribeGatewayLoggingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayModificationClassesRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayModificationClassesResponseBody : Tea.TeaModel {
    public class TargetGatewayClasses : Tea.TeaModel {
        public class TargetGatewayClass : Tea.TeaModel {
            public var gatewayClass: String?

            public var isAvailable: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.gatewayClass != nil {
                    map["GatewayClass"] = self.gatewayClass!
                }
                if self.isAvailable != nil {
                    map["IsAvailable"] = self.isAvailable!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["GatewayClass"] as? String {
                    self.gatewayClass = value
                }
                if let value = dict["IsAvailable"] as? Bool {
                    self.isAvailable = value
                }
            }
        }
        public var targetGatewayClass: [DescribeGatewayModificationClassesResponseBody.TargetGatewayClasses.TargetGatewayClass]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.targetGatewayClass != nil {
                var tmp : [Any] = []
                for k in self.targetGatewayClass! {
                    tmp.append(k.toMap())
                }
                map["TargetGatewayClass"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TargetGatewayClass"] as? [Any?] {
                var tmp : [DescribeGatewayModificationClassesResponseBody.TargetGatewayClasses.TargetGatewayClass] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewayModificationClassesResponseBody.TargetGatewayClasses.TargetGatewayClass()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.targetGatewayClass = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var targetGatewayClasses: DescribeGatewayModificationClassesResponseBody.TargetGatewayClasses?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.targetGatewayClasses?.validate()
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
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.targetGatewayClasses != nil {
            map["TargetGatewayClasses"] = self.targetGatewayClasses?.toMap()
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TargetGatewayClasses"] as? [String: Any?] {
            var model = DescribeGatewayModificationClassesResponseBody.TargetGatewayClasses()
            model.fromMap(value)
            self.targetGatewayClasses = model
        }
    }
}

public class DescribeGatewayModificationClassesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayModificationClassesResponseBody?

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
            var model = DescribeGatewayModificationClassesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayNFSClientsRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayNFSClientsResponseBody : Tea.TeaModel {
    public class ClientInfoList : Tea.TeaModel {
        public class ClientInfo : Tea.TeaModel {
            public var clientIpAddr: String?

            public var hasNFSv3: Bool?

            public var hasNFSv40: Bool?

            public var hasNFSv41: Bool?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.clientIpAddr != nil {
                    map["ClientIpAddr"] = self.clientIpAddr!
                }
                if self.hasNFSv3 != nil {
                    map["HasNFSv3"] = self.hasNFSv3!
                }
                if self.hasNFSv40 != nil {
                    map["HasNFSv40"] = self.hasNFSv40!
                }
                if self.hasNFSv41 != nil {
                    map["HasNFSv41"] = self.hasNFSv41!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ClientIpAddr"] as? String {
                    self.clientIpAddr = value
                }
                if let value = dict["HasNFSv3"] as? Bool {
                    self.hasNFSv3 = value
                }
                if let value = dict["HasNFSv40"] as? Bool {
                    self.hasNFSv40 = value
                }
                if let value = dict["HasNFSv41"] as? Bool {
                    self.hasNFSv41 = value
                }
            }
        }
        public var clientInfo: [DescribeGatewayNFSClientsResponseBody.ClientInfoList.ClientInfo]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.clientInfo != nil {
                var tmp : [Any] = []
                for k in self.clientInfo! {
                    tmp.append(k.toMap())
                }
                map["ClientInfo"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ClientInfo"] as? [Any?] {
                var tmp : [DescribeGatewayNFSClientsResponseBody.ClientInfoList.ClientInfo] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewayNFSClientsResponseBody.ClientInfoList.ClientInfo()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.clientInfo = tmp
            }
        }
    }
    public var clientInfoList: DescribeGatewayNFSClientsResponseBody.ClientInfoList?

    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

    public var totalCount: Int32?

    public var version3Enabled: Bool?

    public var version40Enabled: Bool?

    public var version41Enabled: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.clientInfoList?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientInfoList != nil {
            map["ClientInfoList"] = self.clientInfoList?.toMap()
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.version3Enabled != nil {
            map["Version3Enabled"] = self.version3Enabled!
        }
        if self.version40Enabled != nil {
            map["Version40Enabled"] = self.version40Enabled!
        }
        if self.version41Enabled != nil {
            map["Version41Enabled"] = self.version41Enabled!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientInfoList"] as? [String: Any?] {
            var model = DescribeGatewayNFSClientsResponseBody.ClientInfoList()
            model.fromMap(value)
            self.clientInfoList = model
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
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
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["Version3Enabled"] as? Bool {
            self.version3Enabled = value
        }
        if let value = dict["Version40Enabled"] as? Bool {
            self.version40Enabled = value
        }
        if let value = dict["Version41Enabled"] as? Bool {
            self.version41Enabled = value
        }
    }
}

public class DescribeGatewayNFSClientsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayNFSClientsResponseBody?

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
            var model = DescribeGatewayNFSClientsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewaySMBClientsRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewaySMBClientsResponseBody : Tea.TeaModel {
    public class ClientInfoList : Tea.TeaModel {
        public class ClientInfo : Tea.TeaModel {
            public var clientIpAddr: String?

            public var group: String?

            public var protocolVersion: String?

            public var signing: String?

            public var username: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.clientIpAddr != nil {
                    map["ClientIpAddr"] = self.clientIpAddr!
                }
                if self.group != nil {
                    map["Group"] = self.group!
                }
                if self.protocolVersion != nil {
                    map["ProtocolVersion"] = self.protocolVersion!
                }
                if self.signing != nil {
                    map["Signing"] = self.signing!
                }
                if self.username != nil {
                    map["Username"] = self.username!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ClientIpAddr"] as? String {
                    self.clientIpAddr = value
                }
                if let value = dict["Group"] as? String {
                    self.group = value
                }
                if let value = dict["ProtocolVersion"] as? String {
                    self.protocolVersion = value
                }
                if let value = dict["Signing"] as? String {
                    self.signing = value
                }
                if let value = dict["Username"] as? String {
                    self.username = value
                }
            }
        }
        public var clientInfo: [DescribeGatewaySMBClientsResponseBody.ClientInfoList.ClientInfo]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.clientInfo != nil {
                var tmp : [Any] = []
                for k in self.clientInfo! {
                    tmp.append(k.toMap())
                }
                map["ClientInfo"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["ClientInfo"] as? [Any?] {
                var tmp : [DescribeGatewaySMBClientsResponseBody.ClientInfoList.ClientInfo] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewaySMBClientsResponseBody.ClientInfoList.ClientInfo()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.clientInfo = tmp
            }
        }
    }
    public var clientInfoList: DescribeGatewaySMBClientsResponseBody.ClientInfoList?

    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

    public var totalCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.clientInfoList?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.clientInfoList != nil {
            map["ClientInfoList"] = self.clientInfoList?.toMap()
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ClientInfoList"] as? [String: Any?] {
            var model = DescribeGatewaySMBClientsResponseBody.ClientInfoList()
            model.fromMap(value)
            self.clientInfoList = model
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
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
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeGatewaySMBClientsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewaySMBClientsResponseBody?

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
            var model = DescribeGatewaySMBClientsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewaySMBSecurityStrategyRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewaySMBSecurityStrategyResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var securityStrategy: String?

    public var smbEncryptStrategy: String?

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
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.securityStrategy != nil {
            map["SecurityStrategy"] = self.securityStrategy!
        }
        if self.smbEncryptStrategy != nil {
            map["SmbEncryptStrategy"] = self.smbEncryptStrategy!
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["SecurityStrategy"] as? String {
            self.securityStrategy = value
        }
        if let value = dict["SmbEncryptStrategy"] as? String {
            self.smbEncryptStrategy = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeGatewaySMBSecurityStrategyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewaySMBSecurityStrategyResponseBody?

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
            var model = DescribeGatewaySMBSecurityStrategyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewaySMBUsersRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewaySMBUsersResponseBody : Tea.TeaModel {
    public class Users : Tea.TeaModel {
        public class User : Tea.TeaModel {
            public var username: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.username != nil {
                    map["Username"] = self.username!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["Username"] as? String {
                    self.username = value
                }
            }
        }
        public var user: [DescribeGatewaySMBUsersResponseBody.Users.User]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.user != nil {
                var tmp : [Any] = []
                for k in self.user! {
                    tmp.append(k.toMap())
                }
                map["User"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["User"] as? [Any?] {
                var tmp : [DescribeGatewaySMBUsersResponseBody.Users.User] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewaySMBUsersResponseBody.Users.User()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.user = tmp
            }
        }
    }
    public var activeDirectory: Bool?

    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

    public var totalCount: Int32?

    public var users: DescribeGatewaySMBUsersResponseBody.Users?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.users?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.activeDirectory != nil {
            map["ActiveDirectory"] = self.activeDirectory!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        if self.users != nil {
            map["Users"] = self.users?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ActiveDirectory"] as? Bool {
            self.activeDirectory = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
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
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
        if let value = dict["Users"] as? [String: Any?] {
            var model = DescribeGatewaySMBUsersResponseBody.Users()
            model.fromMap(value)
            self.users = model
        }
    }
}

public class DescribeGatewaySMBUsersResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewaySMBUsersResponseBody?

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
            var model = DescribeGatewaySMBUsersResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewayTypesRequest : Tea.TeaModel {
    public var gatewayLocation: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayLocation != nil {
            map["GatewayLocation"] = self.gatewayLocation!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayLocation"] as? String {
            self.gatewayLocation = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeGatewayTypesResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

    public var types: String?

    public override init() {
        super.init()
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
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.types != nil {
            map["Types"] = self.types!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["Types"] as? String {
            self.types = value
        }
    }
}

public class DescribeGatewayTypesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewayTypesResponseBody?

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
            var model = DescribeGatewayTypesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeGatewaysRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var resourceRegionId: String?

    public var securityToken: String?

    public var storageBundleId: String?

    public override init() {
        super.init()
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
        if self.resourceRegionId != nil {
            map["ResourceRegionId"] = self.resourceRegionId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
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
        if let value = dict["ResourceRegionId"] as? String {
            self.resourceRegionId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
    }
}

public class DescribeGatewaysResponseBody : Tea.TeaModel {
    public class Gateways : Tea.TeaModel {
        public class Gateway : Tea.TeaModel {
            public class ElasticNodes : Tea.TeaModel {
                public var elasticNode: [String]?

                public override init() {
                    super.init()
                }

                public init(_ dict: [String: Any]) {
                    super.init()
                    self.fromMap(dict)
                }

                public override func validate() throws -> Void {
                }

                public override func toMap() -> [String : Any] {
                    var map = super.toMap()
                    if self.elasticNode != nil {
                        map["ElasticNode"] = self.elasticNode!
                    }
                    return map
                }

                public override func fromMap(_ dict: [String: Any?]?) -> Void {
                    guard let dict else { return }
                    if let value = dict["ElasticNode"] as? [String] {
                        self.elasticNode = value
                    }
                }
            }
            public var activatedTime: Int64?

            public var buyURL: String?

            public var capacity: Int32?

            public var category: String?

            public var commonBuyInstanceId: String?

            public var createdTime: Int64?

            public var dataLoadInterval: Int32?

            public var dataLoadType: String?

            public var description_: String?

            public var ecsInstanceId: String?

            public var elasticGateway: Bool?

            public var elasticNodes: DescribeGatewaysResponseBody.Gateways.Gateway.ElasticNodes?

            public var expireStatus: Int32?

            public var expiredTime: Int64?

            public var gatewayClass: String?

            public var gatewayId: String?

            public var gatewayRegionId: String?

            public var gatewayType: String?

            public var gatewayVersion: String?

            public var highAvailability: Bool?

            public var innerIp: String?

            public var innerIpv6Ip: String?

            public var ip: String?

            public var isPostPaid: Bool?

            public var isReleaseAfterExpiration: Bool?

            public var lastErrorKey: String?

            public var location: String?

            public var maxThroughput: Int32?

            public var name: String?

            public var publicNetworkBandwidth: Int32?

            public var renewURL: String?

            public var secondaryVSwitchId: String?

            public var status: String?

            public var storageBundleId: String?

            public var taskId: String?

            public var type: String?

            public var untrustedEnvInstanceType: String?

            public var vSwitchId: String?

            public var vpcId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
                try self.elasticNodes?.validate()
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.activatedTime != nil {
                    map["ActivatedTime"] = self.activatedTime!
                }
                if self.buyURL != nil {
                    map["BuyURL"] = self.buyURL!
                }
                if self.capacity != nil {
                    map["Capacity"] = self.capacity!
                }
                if self.category != nil {
                    map["Category"] = self.category!
                }
                if self.commonBuyInstanceId != nil {
                    map["CommonBuyInstanceId"] = self.commonBuyInstanceId!
                }
                if self.createdTime != nil {
                    map["CreatedTime"] = self.createdTime!
                }
                if self.dataLoadInterval != nil {
                    map["DataLoadInterval"] = self.dataLoadInterval!
                }
                if self.dataLoadType != nil {
                    map["DataLoadType"] = self.dataLoadType!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.ecsInstanceId != nil {
                    map["EcsInstanceId"] = self.ecsInstanceId!
                }
                if self.elasticGateway != nil {
                    map["ElasticGateway"] = self.elasticGateway!
                }
                if self.elasticNodes != nil {
                    map["ElasticNodes"] = self.elasticNodes?.toMap()
                }
                if self.expireStatus != nil {
                    map["ExpireStatus"] = self.expireStatus!
                }
                if self.expiredTime != nil {
                    map["ExpiredTime"] = self.expiredTime!
                }
                if self.gatewayClass != nil {
                    map["GatewayClass"] = self.gatewayClass!
                }
                if self.gatewayId != nil {
                    map["GatewayId"] = self.gatewayId!
                }
                if self.gatewayRegionId != nil {
                    map["GatewayRegionId"] = self.gatewayRegionId!
                }
                if self.gatewayType != nil {
                    map["GatewayType"] = self.gatewayType!
                }
                if self.gatewayVersion != nil {
                    map["GatewayVersion"] = self.gatewayVersion!
                }
                if self.highAvailability != nil {
                    map["HighAvailability"] = self.highAvailability!
                }
                if self.innerIp != nil {
                    map["InnerIp"] = self.innerIp!
                }
                if self.innerIpv6Ip != nil {
                    map["InnerIpv6Ip"] = self.innerIpv6Ip!
                }
                if self.ip != nil {
                    map["Ip"] = self.ip!
                }
                if self.isPostPaid != nil {
                    map["IsPostPaid"] = self.isPostPaid!
                }
                if self.isReleaseAfterExpiration != nil {
                    map["IsReleaseAfterExpiration"] = self.isReleaseAfterExpiration!
                }
                if self.lastErrorKey != nil {
                    map["LastErrorKey"] = self.lastErrorKey!
                }
                if self.location != nil {
                    map["Location"] = self.location!
                }
                if self.maxThroughput != nil {
                    map["MaxThroughput"] = self.maxThroughput!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.publicNetworkBandwidth != nil {
                    map["PublicNetworkBandwidth"] = self.publicNetworkBandwidth!
                }
                if self.renewURL != nil {
                    map["RenewURL"] = self.renewURL!
                }
                if self.secondaryVSwitchId != nil {
                    map["SecondaryVSwitchId"] = self.secondaryVSwitchId!
                }
                if self.status != nil {
                    map["Status"] = self.status!
                }
                if self.storageBundleId != nil {
                    map["StorageBundleId"] = self.storageBundleId!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.type != nil {
                    map["Type"] = self.type!
                }
                if self.untrustedEnvInstanceType != nil {
                    map["UntrustedEnvInstanceType"] = self.untrustedEnvInstanceType!
                }
                if self.vSwitchId != nil {
                    map["VSwitchId"] = self.vSwitchId!
                }
                if self.vpcId != nil {
                    map["VpcId"] = self.vpcId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ActivatedTime"] as? Int64 {
                    self.activatedTime = value
                }
                if let value = dict["BuyURL"] as? String {
                    self.buyURL = value
                }
                if let value = dict["Capacity"] as? Int32 {
                    self.capacity = value
                }
                if let value = dict["Category"] as? String {
                    self.category = value
                }
                if let value = dict["CommonBuyInstanceId"] as? String {
                    self.commonBuyInstanceId = value
                }
                if let value = dict["CreatedTime"] as? Int64 {
                    self.createdTime = value
                }
                if let value = dict["DataLoadInterval"] as? Int32 {
                    self.dataLoadInterval = value
                }
                if let value = dict["DataLoadType"] as? String {
                    self.dataLoadType = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["EcsInstanceId"] as? String {
                    self.ecsInstanceId = value
                }
                if let value = dict["ElasticGateway"] as? Bool {
                    self.elasticGateway = value
                }
                if let value = dict["ElasticNodes"] as? [String: Any?] {
                    var model = DescribeGatewaysResponseBody.Gateways.Gateway.ElasticNodes()
                    model.fromMap(value)
                    self.elasticNodes = model
                }
                if let value = dict["ExpireStatus"] as? Int32 {
                    self.expireStatus = value
                }
                if let value = dict["ExpiredTime"] as? Int64 {
                    self.expiredTime = value
                }
                if let value = dict["GatewayClass"] as? String {
                    self.gatewayClass = value
                }
                if let value = dict["GatewayId"] as? String {
                    self.gatewayId = value
                }
                if let value = dict["GatewayRegionId"] as? String {
                    self.gatewayRegionId = value
                }
                if let value = dict["GatewayType"] as? String {
                    self.gatewayType = value
                }
                if let value = dict["GatewayVersion"] as? String {
                    self.gatewayVersion = value
                }
                if let value = dict["HighAvailability"] as? Bool {
                    self.highAvailability = value
                }
                if let value = dict["InnerIp"] as? String {
                    self.innerIp = value
                }
                if let value = dict["InnerIpv6Ip"] as? String {
                    self.innerIpv6Ip = value
                }
                if let value = dict["Ip"] as? String {
                    self.ip = value
                }
                if let value = dict["IsPostPaid"] as? Bool {
                    self.isPostPaid = value
                }
                if let value = dict["IsReleaseAfterExpiration"] as? Bool {
                    self.isReleaseAfterExpiration = value
                }
                if let value = dict["LastErrorKey"] as? String {
                    self.lastErrorKey = value
                }
                if let value = dict["Location"] as? String {
                    self.location = value
                }
                if let value = dict["MaxThroughput"] as? Int32 {
                    self.maxThroughput = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["PublicNetworkBandwidth"] as? Int32 {
                    self.publicNetworkBandwidth = value
                }
                if let value = dict["RenewURL"] as? String {
                    self.renewURL = value
                }
                if let value = dict["SecondaryVSwitchId"] as? String {
                    self.secondaryVSwitchId = value
                }
                if let value = dict["Status"] as? String {
                    self.status = value
                }
                if let value = dict["StorageBundleId"] as? String {
                    self.storageBundleId = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["Type"] as? String {
                    self.type = value
                }
                if let value = dict["UntrustedEnvInstanceType"] as? String {
                    self.untrustedEnvInstanceType = value
                }
                if let value = dict["VSwitchId"] as? String {
                    self.vSwitchId = value
                }
                if let value = dict["VpcId"] as? String {
                    self.vpcId = value
                }
            }
        }
        public var gateway: [DescribeGatewaysResponseBody.Gateways.Gateway]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.gateway != nil {
                var tmp : [Any] = []
                for k in self.gateway! {
                    tmp.append(k.toMap())
                }
                map["Gateway"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Gateway"] as? [Any?] {
                var tmp : [DescribeGatewaysResponseBody.Gateways.Gateway] = []
                for v in value {
                    if v != nil {
                        var model = DescribeGatewaysResponseBody.Gateways.Gateway()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.gateway = tmp
            }
        }
    }
    public var code: String?

    public var gateways: DescribeGatewaysResponseBody.Gateways?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

    public var totalCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.gateways?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.gateways != nil {
            map["Gateways"] = self.gateways?.toMap()
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Gateways"] as? [String: Any?] {
            var model = DescribeGatewaysResponseBody.Gateways()
            model.fromMap(value)
            self.gateways = model
        }
        if let value = dict["Message"] as? String {
            self.message = value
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
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeGatewaysResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeGatewaysResponseBody?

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
            var model = DescribeGatewaysResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeRegionsRequest : Tea.TeaModel {
    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeRegionsResponseBody : Tea.TeaModel {
    public class Regions : Tea.TeaModel {
        public class Region : Tea.TeaModel {
            public var regionId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.regionId != nil {
                    map["RegionId"] = self.regionId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["RegionId"] as? String {
                    self.regionId = value
                }
            }
        }
        public var region: [DescribeRegionsResponseBody.Regions.Region]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.region != nil {
                var tmp : [Any] = []
                for k in self.region! {
                    tmp.append(k.toMap())
                }
                map["Region"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Region"] as? [Any?] {
                var tmp : [DescribeRegionsResponseBody.Regions.Region] = []
                for v in value {
                    if v != nil {
                        var model = DescribeRegionsResponseBody.Regions.Region()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.region = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var regions: DescribeRegionsResponseBody.Regions?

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
        try self.regions?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.regions != nil {
            map["Regions"] = self.regions?.toMap()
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Regions"] as? [String: Any?] {
            var model = DescribeRegionsResponseBody.Regions()
            model.fromMap(value)
            self.regions = model
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeRegionsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeRegionsResponseBody?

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
            var model = DescribeRegionsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeStorageBundleRequest : Tea.TeaModel {
    public var securityToken: String?

    public var storageBundleId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
    }
}

public class DescribeStorageBundleResponseBody : Tea.TeaModel {
    public var backendBucketRegionId: String?

    public var code: String?

    public var createdTime: Int64?

    public var description_: String?

    public var message: String?

    public var name: String?

    public var requestId: String?

    public var storageBundleId: String?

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
        if self.backendBucketRegionId != nil {
            map["BackendBucketRegionId"] = self.backendBucketRegionId!
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.createdTime != nil {
            map["CreatedTime"] = self.createdTime!
        }
        if self.description_ != nil {
            map["Description"] = self.description_!
        }
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackendBucketRegionId"] as? String {
            self.backendBucketRegionId = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["CreatedTime"] as? Int64 {
            self.createdTime = value
        }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class DescribeStorageBundleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeStorageBundleResponseBody?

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
            var model = DescribeStorageBundleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeStorageBundlesRequest : Tea.TeaModel {
    public var backendBucketRegionId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.backendBucketRegionId != nil {
            map["BackendBucketRegionId"] = self.backendBucketRegionId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BackendBucketRegionId"] as? String {
            self.backendBucketRegionId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DescribeStorageBundlesResponseBody : Tea.TeaModel {
    public class StorageBundles : Tea.TeaModel {
        public class StorageBundle : Tea.TeaModel {
            public var backendBucketRegionId: String?

            public var createdTime: Int64?

            public var description_: String?

            public var name: String?

            public var storageBundleId: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.backendBucketRegionId != nil {
                    map["BackendBucketRegionId"] = self.backendBucketRegionId!
                }
                if self.createdTime != nil {
                    map["CreatedTime"] = self.createdTime!
                }
                if self.description_ != nil {
                    map["Description"] = self.description_!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.storageBundleId != nil {
                    map["StorageBundleId"] = self.storageBundleId!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["BackendBucketRegionId"] as? String {
                    self.backendBucketRegionId = value
                }
                if let value = dict["CreatedTime"] as? Int64 {
                    self.createdTime = value
                }
                if let value = dict["Description"] as? String {
                    self.description_ = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["StorageBundleId"] as? String {
                    self.storageBundleId = value
                }
            }
        }
        public var storageBundle: [DescribeStorageBundlesResponseBody.StorageBundles.StorageBundle]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.storageBundle != nil {
                var tmp : [Any] = []
                for k in self.storageBundle! {
                    tmp.append(k.toMap())
                }
                map["StorageBundle"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["StorageBundle"] as? [Any?] {
                var tmp : [DescribeStorageBundlesResponseBody.StorageBundles.StorageBundle] = []
                for v in value {
                    if v != nil {
                        var model = DescribeStorageBundlesResponseBody.StorageBundles.StorageBundle()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.storageBundle = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var storageBundles: DescribeStorageBundlesResponseBody.StorageBundles?

    public var success: Bool?

    public var totalCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.storageBundles?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.storageBundles != nil {
            map["StorageBundles"] = self.storageBundles?.toMap()
        }
        if self.success != nil {
            map["Success"] = self.success!
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["StorageBundles"] as? [String: Any?] {
            var model = DescribeStorageBundlesResponseBody.StorageBundles()
            model.fromMap(value)
            self.storageBundles = model
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeStorageBundlesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeStorageBundlesResponseBody?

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
            var model = DescribeStorageBundlesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DescribeTasksRequest : Tea.TeaModel {
    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public var targetId: String?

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
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.targetId != nil {
            map["TargetId"] = self.targetId!
        }
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["TargetId"] as? String {
            self.targetId = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class DescribeTasksResponseBody : Tea.TeaModel {
    public class Tasks : Tea.TeaModel {
        public class SimpleTask : Tea.TeaModel {
            public var createdTime: Int64?

            public var messageKey: String?

            public var name: String?

            public var progress: Int32?

            public var relatedResourceId: String?

            public var stateCode: String?

            public var taskId: String?

            public var updatedTime: Int64?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.createdTime != nil {
                    map["CreatedTime"] = self.createdTime!
                }
                if self.messageKey != nil {
                    map["MessageKey"] = self.messageKey!
                }
                if self.name != nil {
                    map["Name"] = self.name!
                }
                if self.progress != nil {
                    map["Progress"] = self.progress!
                }
                if self.relatedResourceId != nil {
                    map["RelatedResourceId"] = self.relatedResourceId!
                }
                if self.stateCode != nil {
                    map["StateCode"] = self.stateCode!
                }
                if self.taskId != nil {
                    map["TaskId"] = self.taskId!
                }
                if self.updatedTime != nil {
                    map["UpdatedTime"] = self.updatedTime!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["CreatedTime"] as? Int64 {
                    self.createdTime = value
                }
                if let value = dict["MessageKey"] as? String {
                    self.messageKey = value
                }
                if let value = dict["Name"] as? String {
                    self.name = value
                }
                if let value = dict["Progress"] as? Int32 {
                    self.progress = value
                }
                if let value = dict["RelatedResourceId"] as? String {
                    self.relatedResourceId = value
                }
                if let value = dict["StateCode"] as? String {
                    self.stateCode = value
                }
                if let value = dict["TaskId"] as? String {
                    self.taskId = value
                }
                if let value = dict["UpdatedTime"] as? Int64 {
                    self.updatedTime = value
                }
            }
        }
        public var simpleTask: [DescribeTasksResponseBody.Tasks.SimpleTask]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.simpleTask != nil {
                var tmp : [Any] = []
                for k in self.simpleTask! {
                    tmp.append(k.toMap())
                }
                map["SimpleTask"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["SimpleTask"] as? [Any?] {
                var tmp : [DescribeTasksResponseBody.Tasks.SimpleTask] = []
                for v in value {
                    if v != nil {
                        var model = DescribeTasksResponseBody.Tasks.SimpleTask()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.simpleTask = tmp
            }
        }
    }
    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

    public var tasks: DescribeTasksResponseBody.Tasks?

    public var totalCount: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tasks?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.tasks != nil {
            map["Tasks"] = self.tasks?.toMap()
        }
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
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
        if let value = dict["Tasks"] as? [String: Any?] {
            var model = DescribeTasksResponseBody.Tasks()
            model.fromMap(value)
            self.tasks = model
        }
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class DescribeTasksResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DescribeTasksResponseBody?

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
            var model = DescribeTasksResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class DisableGatewayLoggingRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class DisableGatewayLoggingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class DisableGatewayLoggingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: DisableGatewayLoggingResponseBody?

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
            var model = DisableGatewayLoggingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class EnableGatewayLoggingRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class EnableGatewayLoggingResponseBody : Tea.TeaModel {
    public var code: String?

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

public class EnableGatewayLoggingResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: EnableGatewayLoggingResponseBody?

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
            var model = EnableGatewayLoggingResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ExpandCacheDiskRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var localFilePath: String?

    public var newSizeInGB: Int32?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.localFilePath != nil {
            map["LocalFilePath"] = self.localFilePath!
        }
        if self.newSizeInGB != nil {
            map["NewSizeInGB"] = self.newSizeInGB!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["LocalFilePath"] as? String {
            self.localFilePath = value
        }
        if let value = dict["NewSizeInGB"] as? Int32 {
            self.newSizeInGB = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class ExpandCacheDiskResponseBody : Tea.TeaModel {
    public var buyURL: String?

    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.buyURL != nil {
            map["BuyURL"] = self.buyURL!
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BuyURL"] as? String {
            self.buyURL = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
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
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ExpandCacheDiskResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ExpandCacheDiskResponseBody?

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
            var model = ExpandCacheDiskResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ExpandGatewayFileShareRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var indexId: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
    }
}

public class ExpandGatewayFileShareResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ExpandGatewayFileShareResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ExpandGatewayFileShareResponseBody?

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
            var model = ExpandGatewayFileShareResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ExpandGatewayNetworkBandwidthRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var newNetworkBandwidth: Int32?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.newNetworkBandwidth != nil {
            map["NewNetworkBandwidth"] = self.newNetworkBandwidth!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["NewNetworkBandwidth"] as? Int32 {
            self.newNetworkBandwidth = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class ExpandGatewayNetworkBandwidthResponseBody : Tea.TeaModel {
    public var buyURL: String?

    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.buyURL != nil {
            map["BuyURL"] = self.buyURL!
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BuyURL"] as? String {
            self.buyURL = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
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
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ExpandGatewayNetworkBandwidthResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ExpandGatewayNetworkBandwidthResponseBody?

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
            var model = ExpandGatewayNetworkBandwidthResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListAlertEventsRequest : Tea.TeaModel {
    public var firstTriggerTimestampEndTime: Int64?

    public var firstTriggerTimestampStartTime: Int64?

    public var gatewayId: String?

    public var gatewayRegionId: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var securityToken: String?

    public var shareIndexId: String?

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
        if self.firstTriggerTimestampEndTime != nil {
            map["FirstTriggerTimestampEndTime"] = self.firstTriggerTimestampEndTime!
        }
        if self.firstTriggerTimestampStartTime != nil {
            map["FirstTriggerTimestampStartTime"] = self.firstTriggerTimestampStartTime!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.gatewayRegionId != nil {
            map["GatewayRegionId"] = self.gatewayRegionId!
        }
        if self.pageNumber != nil {
            map["PageNumber"] = self.pageNumber!
        }
        if self.pageSize != nil {
            map["PageSize"] = self.pageSize!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.shareIndexId != nil {
            map["ShareIndexId"] = self.shareIndexId!
        }
        if self.status != nil {
            map["Status"] = self.status!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["FirstTriggerTimestampEndTime"] as? Int64 {
            self.firstTriggerTimestampEndTime = value
        }
        if let value = dict["FirstTriggerTimestampStartTime"] as? Int64 {
            self.firstTriggerTimestampStartTime = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["GatewayRegionId"] as? String {
            self.gatewayRegionId = value
        }
        if let value = dict["PageNumber"] as? Int32 {
            self.pageNumber = value
        }
        if let value = dict["PageSize"] as? Int32 {
            self.pageSize = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ShareIndexId"] as? String {
            self.shareIndexId = value
        }
        if let value = dict["Status"] as? String {
            self.status = value
        }
    }
}

public class ListAlertEventsResponseBody : Tea.TeaModel {
    public class AlertEvents : Tea.TeaModel {
        public var accountId: Int64?

        public var display: Bool?

        public var firstTriggerTimestamp: Int64?

        public var gatewayId: String?

        public var gatewayStatus: String?

        public var lastTriggerTimestamp: Int64?

        public var level: String?

        public var regionId: String?

        public var shareIndexId: String?

        public var shareStatus: String?

        public var status: String?

        public var storageBundleId: String?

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
            if self.accountId != nil {
                map["AccountId"] = self.accountId!
            }
            if self.display != nil {
                map["Display"] = self.display!
            }
            if self.firstTriggerTimestamp != nil {
                map["FirstTriggerTimestamp"] = self.firstTriggerTimestamp!
            }
            if self.gatewayId != nil {
                map["GatewayId"] = self.gatewayId!
            }
            if self.gatewayStatus != nil {
                map["GatewayStatus"] = self.gatewayStatus!
            }
            if self.lastTriggerTimestamp != nil {
                map["LastTriggerTimestamp"] = self.lastTriggerTimestamp!
            }
            if self.level != nil {
                map["Level"] = self.level!
            }
            if self.regionId != nil {
                map["RegionId"] = self.regionId!
            }
            if self.shareIndexId != nil {
                map["ShareIndexId"] = self.shareIndexId!
            }
            if self.shareStatus != nil {
                map["ShareStatus"] = self.shareStatus!
            }
            if self.status != nil {
                map["Status"] = self.status!
            }
            if self.storageBundleId != nil {
                map["StorageBundleId"] = self.storageBundleId!
            }
            if self.type != nil {
                map["Type"] = self.type!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["AccountId"] as? Int64 {
                self.accountId = value
            }
            if let value = dict["Display"] as? Bool {
                self.display = value
            }
            if let value = dict["FirstTriggerTimestamp"] as? Int64 {
                self.firstTriggerTimestamp = value
            }
            if let value = dict["GatewayId"] as? String {
                self.gatewayId = value
            }
            if let value = dict["GatewayStatus"] as? String {
                self.gatewayStatus = value
            }
            if let value = dict["LastTriggerTimestamp"] as? Int64 {
                self.lastTriggerTimestamp = value
            }
            if let value = dict["Level"] as? String {
                self.level = value
            }
            if let value = dict["RegionId"] as? String {
                self.regionId = value
            }
            if let value = dict["ShareIndexId"] as? String {
                self.shareIndexId = value
            }
            if let value = dict["ShareStatus"] as? String {
                self.shareStatus = value
            }
            if let value = dict["Status"] as? String {
                self.status = value
            }
            if let value = dict["StorageBundleId"] as? String {
                self.storageBundleId = value
            }
            if let value = dict["Type"] as? String {
                self.type = value
            }
        }
    }
    public var alertEvents: [ListAlertEventsResponseBody.AlertEvents]?

    public var code: String?

    public var message: String?

    public var pageNumber: Int32?

    public var pageSize: Int32?

    public var requestId: String?

    public var success: Bool?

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
        if self.alertEvents != nil {
            var tmp : [Any] = []
            for k in self.alertEvents! {
                tmp.append(k.toMap())
            }
            map["AlertEvents"] = tmp
        }
        if self.code != nil {
            map["Code"] = self.code!
        }
        if self.message != nil {
            map["Message"] = self.message!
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
        if self.totalCount != nil {
            map["TotalCount"] = self.totalCount!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AlertEvents"] as? [Any?] {
            var tmp : [ListAlertEventsResponseBody.AlertEvents] = []
            for v in value {
                if v != nil {
                    var model = ListAlertEventsResponseBody.AlertEvents()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.alertEvents = tmp
        }
        if let value = dict["Code"] as? String {
            self.code = value
        }
        if let value = dict["Message"] as? String {
            self.message = value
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
        if let value = dict["TotalCount"] as? Int32 {
            self.totalCount = value
        }
    }
}

public class ListAlertEventsResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListAlertEventsResponseBody?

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
            var model = ListAlertEventsResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ListTagResourcesRequest : Tea.TeaModel {
    public class Tag : Tea.TeaModel {
        public var key: String?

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
            if self.key != nil {
                map["Key"] = self.key!
            }
            if self.value != nil {
                map["Value"] = self.value!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["Value"] as? String {
                self.value = value
            }
        }
    }
    public var nextToken: String?

    public var regionId: String?

    public var resourceId: [String]?

    public var resourceRegionId: String?

    public var resourceType: String?

    public var securityToken: String?

    public var tag: [ListTagResourcesRequest.Tag]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceRegionId != nil {
            map["ResourceRegionId"] = self.resourceRegionId!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["Tag"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["ResourceRegionId"] as? String {
            self.resourceRegionId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Tag"] as? [Any?] {
            var tmp : [ListTagResourcesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = ListTagResourcesRequest.Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tag = tmp
        }
    }
}

public class ListTagResourcesResponseBody : Tea.TeaModel {
    public class TagResources : Tea.TeaModel {
        public class TagResource : Tea.TeaModel {
            public var resourceId: String?

            public var resourceType: String?

            public var tagKey: String?

            public var tagValue: String?

            public override init() {
                super.init()
            }

            public init(_ dict: [String: Any]) {
                super.init()
                self.fromMap(dict)
            }

            public override func validate() throws -> Void {
            }

            public override func toMap() -> [String : Any] {
                var map = super.toMap()
                if self.resourceId != nil {
                    map["ResourceId"] = self.resourceId!
                }
                if self.resourceType != nil {
                    map["ResourceType"] = self.resourceType!
                }
                if self.tagKey != nil {
                    map["TagKey"] = self.tagKey!
                }
                if self.tagValue != nil {
                    map["TagValue"] = self.tagValue!
                }
                return map
            }

            public override func fromMap(_ dict: [String: Any?]?) -> Void {
                guard let dict else { return }
                if let value = dict["ResourceId"] as? String {
                    self.resourceId = value
                }
                if let value = dict["ResourceType"] as? String {
                    self.resourceType = value
                }
                if let value = dict["TagKey"] as? String {
                    self.tagKey = value
                }
                if let value = dict["TagValue"] as? String {
                    self.tagValue = value
                }
            }
        }
        public var tagResource: [ListTagResourcesResponseBody.TagResources.TagResource]?

        public override init() {
            super.init()
        }

        public init(_ dict: [String: Any]) {
            super.init()
            self.fromMap(dict)
        }

        public override func validate() throws -> Void {
        }

        public override func toMap() -> [String : Any] {
            var map = super.toMap()
            if self.tagResource != nil {
                var tmp : [Any] = []
                for k in self.tagResource! {
                    tmp.append(k.toMap())
                }
                map["TagResource"] = tmp
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["TagResource"] as? [Any?] {
                var tmp : [ListTagResourcesResponseBody.TagResources.TagResource] = []
                for v in value {
                    if v != nil {
                        var model = ListTagResourcesResponseBody.TagResources.TagResource()
                        if v != nil {
                            model.fromMap(v as? [String: Any?])
                        }
                        tmp.append(model)
                    }
                }
                self.tagResource = tmp
            }
        }
    }
    public var nextToken: String?

    public var requestId: String?

    public var tagResources: ListTagResourcesResponseBody.TagResources?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
        try self.tagResources?.validate()
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.nextToken != nil {
            map["NextToken"] = self.nextToken!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.tagResources != nil {
            map["TagResources"] = self.tagResources?.toMap()
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["NextToken"] as? String {
            self.nextToken = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["TagResources"] as? [String: Any?] {
            var model = ListTagResourcesResponseBody.TagResources()
            model.fromMap(value)
            self.tagResources = model
        }
    }
}

public class ListTagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ListTagResourcesResponseBody?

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
            var model = ListTagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyGatewayRequest : Tea.TeaModel {
    public var description_: String?

    public var gatewayId: String?

    public var name: String?

    public var securityToken: String?

    public override init() {
        super.init()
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
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["Description"] as? String {
            self.description_ = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class ModifyGatewayResponseBody : Tea.TeaModel {
    public var code: String?

    public var gatewayId: String?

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
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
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
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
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

public class ModifyGatewayResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyGatewayResponseBody?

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
            var model = ModifyGatewayResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyGatewayClassRequest : Tea.TeaModel {
    public var gatewayClass: String?

    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayClass != nil {
            map["GatewayClass"] = self.gatewayClass!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayClass"] as? String {
            self.gatewayClass = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class ModifyGatewayClassResponseBody : Tea.TeaModel {
    public var buyURL: String?

    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.buyURL != nil {
            map["BuyURL"] = self.buyURL!
        }
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["BuyURL"] as? String {
            self.buyURL = value
        }
        if let value = dict["Code"] as? String {
            self.code = value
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
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ModifyGatewayClassResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyGatewayClassResponseBody?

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
            var model = ModifyGatewayClassResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyGatewayFileShareWatermarkRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var indexId: String?

    public var securityToken: String?

    public var watermark: Int32?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.watermark != nil {
            map["Watermark"] = self.watermark!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Watermark"] as? Int32 {
            self.watermark = value
        }
    }
}

public class ModifyGatewayFileShareWatermarkResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class ModifyGatewayFileShareWatermarkResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyGatewayFileShareWatermarkResponseBody?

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
            var model = ModifyGatewayFileShareWatermarkResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class ModifyStorageBundleRequest : Tea.TeaModel {
    public var description_: String?

    public var name: String?

    public var securityToken: String?

    public var storageBundleId: String?

    public override init() {
        super.init()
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
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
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
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
    }
}

public class ModifyStorageBundleResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var storageBundleId: String?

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
        if self.message != nil {
            map["Message"] = self.message!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        if self.storageBundleId != nil {
            map["StorageBundleId"] = self.storageBundleId!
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
        if let value = dict["Message"] as? String {
            self.message = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
        if let value = dict["StorageBundleId"] as? String {
            self.storageBundleId = value
        }
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
    }
}

public class ModifyStorageBundleResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: ModifyStorageBundleResponseBody?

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
            var model = ModifyStorageBundleResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class OpenSgwServiceResponseBody : Tea.TeaModel {
    public var orderId: String?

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
        if self.orderId != nil {
            map["OrderId"] = self.orderId!
        }
        if self.requestId != nil {
            map["RequestId"] = self.requestId!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["OrderId"] as? String {
            self.orderId = value
        }
        if let value = dict["RequestId"] as? String {
            self.requestId = value
        }
    }
}

public class OpenSgwServiceResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: OpenSgwServiceResponseBody?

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
            var model = OpenSgwServiceResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RemoveSharesFromExpressSyncRequest : Tea.TeaModel {
    public var expressSyncId: String?

    public var gatewayShares: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.expressSyncId != nil {
            map["ExpressSyncId"] = self.expressSyncId!
        }
        if self.gatewayShares != nil {
            map["GatewayShares"] = self.gatewayShares!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ExpressSyncId"] as? String {
            self.expressSyncId = value
        }
        if let value = dict["GatewayShares"] as? String {
            self.gatewayShares = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class RemoveSharesFromExpressSyncResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class RemoveSharesFromExpressSyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RemoveSharesFromExpressSyncResponseBody?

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
            var model = RemoveSharesFromExpressSyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class RestartFileSharesRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public var shareProtocol: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.shareProtocol != nil {
            map["ShareProtocol"] = self.shareProtocol!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ShareProtocol"] as? String {
            self.shareProtocol = value
        }
    }
}

public class RestartFileSharesResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class RestartFileSharesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: RestartFileSharesResponseBody?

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
            var model = RestartFileSharesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetGatewayADInfoRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var isEnabled: Bool?

    public var password: String?

    public var securityToken: String?

    public var serverIp: String?

    public var username: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.isEnabled != nil {
            map["IsEnabled"] = self.isEnabled!
        }
        if self.password != nil {
            map["Password"] = self.password!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverIp != nil {
            map["ServerIp"] = self.serverIp!
        }
        if self.username != nil {
            map["Username"] = self.username!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IsEnabled"] as? Bool {
            self.isEnabled = value
        }
        if let value = dict["Password"] as? String {
            self.password = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerIp"] as? String {
            self.serverIp = value
        }
        if let value = dict["Username"] as? String {
            self.username = value
        }
    }
}

public class SetGatewayADInfoResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class SetGatewayADInfoResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetGatewayADInfoResponseBody?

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
            var model = SetGatewayADInfoResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetGatewayDNSRequest : Tea.TeaModel {
    public var dnsServer: String?

    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.dnsServer != nil {
            map["DnsServer"] = self.dnsServer!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["DnsServer"] as? String {
            self.dnsServer = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class SetGatewayDNSResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class SetGatewayDNSResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetGatewayDNSResponseBody?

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
            var model = SetGatewayDNSResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class SetGatewaySMBSecurityStrategyRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityStrategy: String?

    public var securityToken: String?

    public var smbEncryptStrategy: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityStrategy != nil {
            map["SecurityStrategy"] = self.securityStrategy!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.smbEncryptStrategy != nil {
            map["SmbEncryptStrategy"] = self.smbEncryptStrategy!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityStrategy"] as? String {
            self.securityStrategy = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["SmbEncryptStrategy"] as? String {
            self.smbEncryptStrategy = value
        }
    }
}

public class SetGatewaySMBSecurityStrategyResponseBody : Tea.TeaModel {
    public var code: String?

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

public class SetGatewaySMBSecurityStrategyResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: SetGatewaySMBSecurityStrategyResponseBody?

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
            var model = SetGatewaySMBSecurityStrategyResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TagResourcesRequest : Tea.TeaModel {
    public class Tag : Tea.TeaModel {
        public var key: String?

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
            if self.key != nil {
                map["Key"] = self.key!
            }
            if self.value != nil {
                map["Value"] = self.value!
            }
            return map
        }

        public override func fromMap(_ dict: [String: Any?]?) -> Void {
            guard let dict else { return }
            if let value = dict["Key"] as? String {
                self.key = value
            }
            if let value = dict["Value"] as? String {
                self.value = value
            }
        }
    }
    public var regionId: String?

    public var resourceId: [String]?

    public var resourceRegionId: String?

    public var resourceType: String?

    public var securityToken: String?

    public var tag: [TagResourcesRequest.Tag]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceRegionId != nil {
            map["ResourceRegionId"] = self.resourceRegionId!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.tag != nil {
            var tmp : [Any] = []
            for k in self.tag! {
                tmp.append(k.toMap())
            }
            map["Tag"] = tmp
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["ResourceRegionId"] as? String {
            self.resourceRegionId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Tag"] as? [Any?] {
            var tmp : [TagResourcesRequest.Tag] = []
            for v in value {
                if v != nil {
                    var model = TagResourcesRequest.Tag()
                    if v != nil {
                        model.fromMap(v as? [String: Any?])
                    }
                    tmp.append(model)
                }
            }
            self.tag = tmp
        }
    }
}

public class TagResourcesResponseBody : Tea.TeaModel {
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

public class TagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TagResourcesResponseBody?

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
            var model = TagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class TriggerGatewayRemoteSyncRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var indexId: String?

    public var path: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.path != nil {
            map["Path"] = self.path!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["Path"] as? String {
            self.path = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class TriggerGatewayRemoteSyncResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class TriggerGatewayRemoteSyncResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: TriggerGatewayRemoteSyncResponseBody?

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
            var model = TriggerGatewayRemoteSyncResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UntagResourcesRequest : Tea.TeaModel {
    public var all: Bool?

    public var regionId: String?

    public var resourceId: [String]?

    public var resourceRegionId: String?

    public var resourceType: String?

    public var securityToken: String?

    public var tagKey: [String]?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.all != nil {
            map["All"] = self.all!
        }
        if self.regionId != nil {
            map["RegionId"] = self.regionId!
        }
        if self.resourceId != nil {
            map["ResourceId"] = self.resourceId!
        }
        if self.resourceRegionId != nil {
            map["ResourceRegionId"] = self.resourceRegionId!
        }
        if self.resourceType != nil {
            map["ResourceType"] = self.resourceType!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.tagKey != nil {
            map["TagKey"] = self.tagKey!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["All"] as? Bool {
            self.all = value
        }
        if let value = dict["RegionId"] as? String {
            self.regionId = value
        }
        if let value = dict["ResourceId"] as? [String] {
            self.resourceId = value
        }
        if let value = dict["ResourceRegionId"] as? String {
            self.resourceRegionId = value
        }
        if let value = dict["ResourceType"] as? String {
            self.resourceType = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["TagKey"] as? [String] {
            self.tagKey = value
        }
    }
}

public class UntagResourcesResponseBody : Tea.TeaModel {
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

public class UntagResourcesResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UntagResourcesResponseBody?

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
            var model = UntagResourcesResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateGatewayBlockVolumeRequest : Tea.TeaModel {
    public var chapEnabled: Bool?

    public var chapInPassword: String?

    public var chapInUser: String?

    public var gatewayId: String?

    public var indexId: String?

    public var securityToken: String?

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
        if self.chapEnabled != nil {
            map["ChapEnabled"] = self.chapEnabled!
        }
        if self.chapInPassword != nil {
            map["ChapInPassword"] = self.chapInPassword!
        }
        if self.chapInUser != nil {
            map["ChapInUser"] = self.chapInUser!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.size != nil {
            map["Size"] = self.size!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["ChapEnabled"] as? Bool {
            self.chapEnabled = value
        }
        if let value = dict["ChapInPassword"] as? String {
            self.chapInPassword = value
        }
        if let value = dict["ChapInUser"] as? String {
            self.chapInUser = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["Size"] as? Int64 {
            self.size = value
        }
    }
}

public class UpdateGatewayBlockVolumeResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class UpdateGatewayBlockVolumeResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateGatewayBlockVolumeResponseBody?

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
            var model = UpdateGatewayBlockVolumeResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpdateGatewayFileShareRequest : Tea.TeaModel {
    public var accessBasedEnumeration: Bool?

    public var backendLimit: Int32?

    public var browsable: Bool?

    public var bypassCacheRead: Bool?

    public var cacheMode: String?

    public var clientSideCmk: String?

    public var clientSideEncryption: Bool?

    public var directIO: Bool?

    public var downloadLimit: Int32?

    public var fastReclaim: Bool?

    public var frontendLimit: Int32?

    public var gatewayId: String?

    public var ignoreDelete: Bool?

    public var inPlace: Bool?

    public var indexId: String?

    public var kmsRotatePeriod: Int64?

    public var lagPeriod: Int64?

    public var name: String?

    public var nfsV4Optimization: Bool?

    public var pollingInterval: Int32?

    public var readOnlyClientList: String?

    public var readOnlyUserList: String?

    public var readWriteClientList: String?

    public var readWriteUserList: String?

    public var remoteSync: Bool?

    public var remoteSyncDownload: Bool?

    public var securityToken: String?

    public var serverSideAlgorithm: String?

    public var serverSideCmk: String?

    public var serverSideEncryption: Bool?

    public var squash: String?

    public var transferAcceleration: Bool?

    public var windowsAcl: Bool?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.accessBasedEnumeration != nil {
            map["AccessBasedEnumeration"] = self.accessBasedEnumeration!
        }
        if self.backendLimit != nil {
            map["BackendLimit"] = self.backendLimit!
        }
        if self.browsable != nil {
            map["Browsable"] = self.browsable!
        }
        if self.bypassCacheRead != nil {
            map["BypassCacheRead"] = self.bypassCacheRead!
        }
        if self.cacheMode != nil {
            map["CacheMode"] = self.cacheMode!
        }
        if self.clientSideCmk != nil {
            map["ClientSideCmk"] = self.clientSideCmk!
        }
        if self.clientSideEncryption != nil {
            map["ClientSideEncryption"] = self.clientSideEncryption!
        }
        if self.directIO != nil {
            map["DirectIO"] = self.directIO!
        }
        if self.downloadLimit != nil {
            map["DownloadLimit"] = self.downloadLimit!
        }
        if self.fastReclaim != nil {
            map["FastReclaim"] = self.fastReclaim!
        }
        if self.frontendLimit != nil {
            map["FrontendLimit"] = self.frontendLimit!
        }
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.ignoreDelete != nil {
            map["IgnoreDelete"] = self.ignoreDelete!
        }
        if self.inPlace != nil {
            map["InPlace"] = self.inPlace!
        }
        if self.indexId != nil {
            map["IndexId"] = self.indexId!
        }
        if self.kmsRotatePeriod != nil {
            map["KmsRotatePeriod"] = self.kmsRotatePeriod!
        }
        if self.lagPeriod != nil {
            map["LagPeriod"] = self.lagPeriod!
        }
        if self.name != nil {
            map["Name"] = self.name!
        }
        if self.nfsV4Optimization != nil {
            map["NfsV4Optimization"] = self.nfsV4Optimization!
        }
        if self.pollingInterval != nil {
            map["PollingInterval"] = self.pollingInterval!
        }
        if self.readOnlyClientList != nil {
            map["ReadOnlyClientList"] = self.readOnlyClientList!
        }
        if self.readOnlyUserList != nil {
            map["ReadOnlyUserList"] = self.readOnlyUserList!
        }
        if self.readWriteClientList != nil {
            map["ReadWriteClientList"] = self.readWriteClientList!
        }
        if self.readWriteUserList != nil {
            map["ReadWriteUserList"] = self.readWriteUserList!
        }
        if self.remoteSync != nil {
            map["RemoteSync"] = self.remoteSync!
        }
        if self.remoteSyncDownload != nil {
            map["RemoteSyncDownload"] = self.remoteSyncDownload!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        if self.serverSideAlgorithm != nil {
            map["ServerSideAlgorithm"] = self.serverSideAlgorithm!
        }
        if self.serverSideCmk != nil {
            map["ServerSideCmk"] = self.serverSideCmk!
        }
        if self.serverSideEncryption != nil {
            map["ServerSideEncryption"] = self.serverSideEncryption!
        }
        if self.squash != nil {
            map["Squash"] = self.squash!
        }
        if self.transferAcceleration != nil {
            map["TransferAcceleration"] = self.transferAcceleration!
        }
        if self.windowsAcl != nil {
            map["WindowsAcl"] = self.windowsAcl!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["AccessBasedEnumeration"] as? Bool {
            self.accessBasedEnumeration = value
        }
        if let value = dict["BackendLimit"] as? Int32 {
            self.backendLimit = value
        }
        if let value = dict["Browsable"] as? Bool {
            self.browsable = value
        }
        if let value = dict["BypassCacheRead"] as? Bool {
            self.bypassCacheRead = value
        }
        if let value = dict["CacheMode"] as? String {
            self.cacheMode = value
        }
        if let value = dict["ClientSideCmk"] as? String {
            self.clientSideCmk = value
        }
        if let value = dict["ClientSideEncryption"] as? Bool {
            self.clientSideEncryption = value
        }
        if let value = dict["DirectIO"] as? Bool {
            self.directIO = value
        }
        if let value = dict["DownloadLimit"] as? Int32 {
            self.downloadLimit = value
        }
        if let value = dict["FastReclaim"] as? Bool {
            self.fastReclaim = value
        }
        if let value = dict["FrontendLimit"] as? Int32 {
            self.frontendLimit = value
        }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["IgnoreDelete"] as? Bool {
            self.ignoreDelete = value
        }
        if let value = dict["InPlace"] as? Bool {
            self.inPlace = value
        }
        if let value = dict["IndexId"] as? String {
            self.indexId = value
        }
        if let value = dict["KmsRotatePeriod"] as? Int64 {
            self.kmsRotatePeriod = value
        }
        if let value = dict["LagPeriod"] as? Int64 {
            self.lagPeriod = value
        }
        if let value = dict["Name"] as? String {
            self.name = value
        }
        if let value = dict["NfsV4Optimization"] as? Bool {
            self.nfsV4Optimization = value
        }
        if let value = dict["PollingInterval"] as? Int32 {
            self.pollingInterval = value
        }
        if let value = dict["ReadOnlyClientList"] as? String {
            self.readOnlyClientList = value
        }
        if let value = dict["ReadOnlyUserList"] as? String {
            self.readOnlyUserList = value
        }
        if let value = dict["ReadWriteClientList"] as? String {
            self.readWriteClientList = value
        }
        if let value = dict["ReadWriteUserList"] as? String {
            self.readWriteUserList = value
        }
        if let value = dict["RemoteSync"] as? Bool {
            self.remoteSync = value
        }
        if let value = dict["RemoteSyncDownload"] as? Bool {
            self.remoteSyncDownload = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
        if let value = dict["ServerSideAlgorithm"] as? String {
            self.serverSideAlgorithm = value
        }
        if let value = dict["ServerSideCmk"] as? String {
            self.serverSideCmk = value
        }
        if let value = dict["ServerSideEncryption"] as? Bool {
            self.serverSideEncryption = value
        }
        if let value = dict["Squash"] as? String {
            self.squash = value
        }
        if let value = dict["TransferAcceleration"] as? Bool {
            self.transferAcceleration = value
        }
        if let value = dict["WindowsAcl"] as? Bool {
            self.windowsAcl = value
        }
    }
}

public class UpdateGatewayFileShareResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class UpdateGatewayFileShareResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpdateGatewayFileShareResponseBody?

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
            var model = UpdateGatewayFileShareResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UpgradeGatewayRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class UpgradeGatewayResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class UpgradeGatewayResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UpgradeGatewayResponseBody?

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
            var model = UpgradeGatewayResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}

public class UploadGatewayLogRequest : Tea.TeaModel {
    public var gatewayId: String?

    public var securityToken: String?

    public override init() {
        super.init()
    }

    public init(_ dict: [String: Any]) {
        super.init()
        self.fromMap(dict)
    }

    public override func validate() throws -> Void {
    }

    public override func toMap() -> [String : Any] {
        var map = super.toMap()
        if self.gatewayId != nil {
            map["GatewayId"] = self.gatewayId!
        }
        if self.securityToken != nil {
            map["SecurityToken"] = self.securityToken!
        }
        return map
    }

    public override func fromMap(_ dict: [String: Any?]?) -> Void {
        guard let dict else { return }
        if let value = dict["GatewayId"] as? String {
            self.gatewayId = value
        }
        if let value = dict["SecurityToken"] as? String {
            self.securityToken = value
        }
    }
}

public class UploadGatewayLogResponseBody : Tea.TeaModel {
    public var code: String?

    public var message: String?

    public var requestId: String?

    public var success: Bool?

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
        if self.code != nil {
            map["Code"] = self.code!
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
        if self.taskId != nil {
            map["TaskId"] = self.taskId!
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
        if let value = dict["Success"] as? Bool {
            self.success = value
        }
        if let value = dict["TaskId"] as? String {
            self.taskId = value
        }
    }
}

public class UploadGatewayLogResponse : Tea.TeaModel {
    public var headers: [String: String]?

    public var statusCode: Int32?

    public var body: UploadGatewayLogResponseBody?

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
            var model = UploadGatewayLogResponseBody()
            model.fromMap(value)
            self.body = model
        }
    }
}
