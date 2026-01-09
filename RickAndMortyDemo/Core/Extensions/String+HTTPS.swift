import Foundation

extension String {
    var httpsFixedURL: URL? {
        let fixed = replacingOccurrences(of: "http://", with: "https://")
        return URL(string: fixed)
    }
}
