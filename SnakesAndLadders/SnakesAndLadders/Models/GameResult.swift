import Foundation

struct GameResult: Codable, Identifiable {
    let id = UUID()
    let winnerName: String
    let date: Date
    let moves: Int
    let playersCount: Int
    
    enum CodingKeys: String, CodingKey {
        case winnerName, date, moves, playersCount
    }
}
