import SwiftUI
import Combine

final class GameViewModel: ObservableObject {
    @Published var players: [Player] = []
    @Published var board: [Tile] = []
    @Published var currentPlayerIndex = 0
    @Published var diceValue = 1
    @Published var isGameFinished = false
    @Published var totalMoves = 0
    @Published var isRollingDice = false
    @Published var showDiceAnimation = false
    @Published var recentMoves: [GameMove] = []
    @Published var showJumpAnimation = false
    @Published var jumpFrom: Int = 0
    @Published var jumpTo: Int = 0
    
    private let boardGenerator = BoardGenerator()
    private let storage = GameStorage()
    private var cancellables = Set<AnyCancellable>()

    let boardSize = 100

    init() {
        // Начинаем с 2 игроков по умолчанию
        startNewGame(playersCount: 2)
    }

    func startNewGame(playersCount: Int) {
        let validPlayersCount = min(max(playersCount, 2), 6)
        
        board = boardGenerator.generateBoard(size: boardSize, specialPairs: 12)
        players = (1...validPlayersCount).map { idx in
            Player(
                name: "Player \(idx)",
                colorHex: Color.predefinedHex(for: idx),
                order: idx
            )
        }

        currentPlayerIndex = 0
        diceValue = 1
        isGameFinished = false
        totalMoves = 0
        recentMoves.removeAll()
    }

    func rollDice() {
        guard !isGameFinished && !isRollingDice else { return }
        
        isRollingDice = true
        showDiceAnimation = true
        
        // Анимация броска кубика
        var rolls = 0
        Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                rolls += 1
                self.diceValue = Int.random(in: 1...6)
                
                if rolls >= 8 {
                    self.finalizeDiceRoll()
                    self.cancellables.removeAll()
                }
            }
            .store(in: &cancellables)
    }
    
    private func finalizeDiceRoll() {
        diceValue = Int.random(in: 1...6)
        totalMoves += 1
        
        let player = players[currentPlayerIndex]
        let moveText = "\(player.name) rolled \(diceValue)"
        let move = GameMove(text: moveText, playerId: player.id)
        addMove(move)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.moveCurrentPlayer(by: self.diceValue)
            self.isRollingDice = false
            self.showDiceAnimation = false
        }
    }

    private func moveCurrentPlayer(by steps: Int) {
        var player = players[currentPlayerIndex]
        let newPosition = min(boardSize, player.position + steps)
        
        // Анимация движения
        withAnimation(.easeInOut(duration: 0.3)) {
            player.position = newPosition
            players[currentPlayerIndex] = player
        }
        
        // Проверка прыжка
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.checkForJump(at: newPosition)
        }
    }
    
    private func checkForJump(at position: Int) {
        guard let jump = board[position - 1].jumpTo else {
            checkWinner()
            if !isGameFinished {
                nextPlayer()
            }
            return
        }
        
        // Анимация прыжка
        jumpFrom = position
        jumpTo = jump
        showJumpAnimation = true
        
        let player = players[currentPlayerIndex]
        let jumpType = jump > position ? "ladder" : "snake"
        let jumpText = "\(player.name) found a \(jumpType)!"
        let move = GameMove(text: jumpText, playerId: player.id)
        addMove(move)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                var player = self.players[self.currentPlayerIndex]
                player.position = jump
                self.players[self.currentPlayerIndex] = player
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.showJumpAnimation = false
                self.checkWinner()
                if !self.isGameFinished {
                    self.nextPlayer()
                }
            }
        }
    }

    private func nextPlayer() {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentPlayerIndex = (currentPlayerIndex + 1) % players.count
        }
    }

    private func checkWinner() {
        let player = players[currentPlayerIndex]
        if player.position >= boardSize {
            isGameFinished = true
            storage.saveResult(GameResult(
                winnerName: player.name,
                date: Date(),
                moves: totalMoves,
                playersCount: players.count
            ))
            
            let winText = "🎉 \(player.name) wins the game!"
            let move = GameMove(text: winText, playerId: player.id)
            addMove(move)
        }
    }
    
    private func addMove(_ move: GameMove) {
        recentMoves.insert(move, at: 0)
        if recentMoves.count > 10 {
            recentMoves = Array(recentMoves.prefix(10))
        }
    }

    func loadHistory() -> [GameResult] {
        storage.loadResults()
    }
}
