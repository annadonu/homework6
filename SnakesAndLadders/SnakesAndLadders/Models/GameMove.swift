import Foundation

struct GameMove: Identifiable, Equatable {
    let id = UUID()
    let text: String
    let timestamp: Date
    let playerId: UUID?
    
    init(text: String, playerId: UUID? = nil) {
        self.text = text
        self.timestamp = Date()
        self.playerId = playerId
    }
    
    static func == (lhs: GameMove, rhs: GameMove) -> Bool {
        lhs.id == rhs.id
    }
}
