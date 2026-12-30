import Foundation

// Search only this product’s SwiftPM or CocoaPods bundle. Bundle.module traps if missing.
private final class ProductBundleAnchor: NSObject {}

enum DarabonbaProductMetadata {
    static let version: String = {
        let name = "AlibabacloudRealTranslationAgent20260622_AlibabacloudRealTranslationAgent20260622.bundle"
        let framework = Bundle(for: ProductBundleAnchor.self)
        let roots = [framework.resourceURL, framework.bundleURL, Bundle.main.resourceURL, Bundle.main.bundleURL]
        for root in roots.compactMap({ $0 }) {
            guard let product = Bundle(url: root.appendingPathComponent(name)),
                  let url = product.url(forResource: "sdk-version", withExtension: "txt"),
                  let raw = try? String(contentsOf: url, encoding: .utf8) else { continue }
            let value = raw.trimmingCharacters(in: .whitespacesAndNewlines)
            if !value.isEmpty, value.count < 80, value.range(of: #"^[0-9]+([.][0-9A-Za-z]+)*(-[a-zA-Z0-9.-]+)?$"#, options: .regularExpression) != nil {
                return value
            }
        }
        return "u"
    }()
}
