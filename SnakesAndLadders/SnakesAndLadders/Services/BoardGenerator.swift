import Foundation

final class BoardGenerator {
    func generateBoard(size: Int = 100, specialPairs count: Int = 12) -> [Tile] {
        var board = (1...size).map { Tile(index: $0, jumpTo: nil) }

        let minIndex = 2
        let maxIndex = size - 1

        var attempts = 0
        var placed = 0

        while placed < count && attempts < count * 10 {
            attempts += 1

            let a = Int.random(in: minIndex...maxIndex)
            let b = Int.random(in: minIndex...maxIndex) // Изменено на let

            if a == b { continue }
            if abs(a - b) < 3 { continue }
            if a == size || b == 1 { continue }
            if board[a - 1].jumpTo != nil || board[b - 1].jumpTo != nil { continue }

            board[a - 1].jumpTo = b
            placed += 1
        }

        return board
    }
}
