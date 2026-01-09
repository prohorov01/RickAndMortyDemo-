import Foundation

struct SHSearchResponse: Decodable {
    let response: String
    let resultsFor: String?
    let results: [SHHero]?
    let error: String?

    enum CodingKeys: String, CodingKey {
        case response
        case resultsFor = "results-for"
        case results
        case error
    }
}
