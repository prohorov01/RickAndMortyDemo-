import Foundation

struct SHHero: Decodable, Identifiable, Hashable {
    let id: String
    let name: String
    let powerstats: Powerstats?
    let biography: Biography?
    let image: HeroImage?

    struct Powerstats: Decodable, Hashable {
        let intelligence: String?
        let strength: String?
        let speed: String?
        let durability: String?
        let power: String?
        let combat: String?
    }

    struct Biography: Decodable, Hashable {
        let fullName: String?
        let placeOfBirth: String?
        let firstAppearance: String?
        let publisher: String?

        enum CodingKeys: String, CodingKey {
            case fullName = "full-name"
            case placeOfBirth = "place-of-birth"
            case firstAppearance = "first-appearance"
            case publisher
        }
    }

    struct HeroImage: Decodable, Hashable {
        let url: String?
    }
}
