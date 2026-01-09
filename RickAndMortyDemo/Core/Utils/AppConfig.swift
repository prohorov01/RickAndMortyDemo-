//import Foundation
//
//enum AppConfig {
//    static var superheroToken: String {
//        guard let value = Bundle.main.object(forInfoDictionaryKey: "SUPERHERO_API_TOKEN") as? String,
//              !value.isEmpty else {
//            fatalError("Missing SUPERHERO_API_TOKEN in Info.plist (Target -> Info)")
//        }
//        return value
//    }
//}

import Foundation
enum AppConfig {
    static var superheroToken: String {
        guard let value = Bundle.main.object(forInfoDictionaryKey: "SUPERHERO_API_TOKEN") as? String,
              !value.isEmpty else {
            fatalError("Missing SUPERHERO_API_TOKEN in Info.plist (check Secrets.xcconfig)")
        }
        return value
    }
}
