import Foundation

struct SHImageResponse: Decodable {
    let response: String
    let id: String?
    let name: String?
    let url: String?
    let error: String?
}
