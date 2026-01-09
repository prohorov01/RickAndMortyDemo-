import Foundation

struct RMPageInfo: Decodable {
    let next: String?
}

struct RMCharactersResponse: Decodable {
    let info: RMPageInfo
    let results: [RMCharacter]
}
