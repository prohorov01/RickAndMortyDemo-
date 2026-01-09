import Foundation

struct RMCharacter: Identifiable, Decodable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let image: String
    let type: String
    let gender: String
}
