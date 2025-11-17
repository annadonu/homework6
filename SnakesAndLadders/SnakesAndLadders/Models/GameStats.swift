import Foundation

struct GameStats: Codable {
    var gamesPlayed: Int
    var totalMoves: Int
    var winsPerPlayer: [String: Int]
    
    init() {
        self.gamesPlayed = 0
        self.totalMoves = 0
        self.winsPerPlayer = [:]
    }
}
