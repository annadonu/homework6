import SwiftUI

struct GameView: View {
    @StateObject private var vm = GameViewModel()
    @State private var showHistory = false
    @State private var showSettings = false
    @State private var selectedPlayersCount = 2 // Отдельное состояние для настроек
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    // Header
                    headerView
                    
                    // Game Board
                    BoardView(
                        board: vm.board,
                        players: vm.players,
                        currentPlayerIndex: vm.currentPlayerIndex,
                        showJumpAnimation: vm.showJumpAnimation,
                        jumpFrom: vm.jumpFrom,
                        jumpTo: vm.jumpTo
                    )
                    .frame(width: UIScreen.main.bounds.width - 40,
                           height: UIScreen.main.bounds.width - 40)
                    
                    // Players info
                    playersGridView
                    
                    // Game controls
                    gameControlsView
                    
                    // Recent moves
                    recentMovesView
                    
                    Spacer(minLength: 20)
                }
                .padding()
            }
            .navigationTitle("Snakes & Ladders")
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
        }
        .sheet(isPresented: $showHistory) {
            HistoryView(results: vm.loadHistory())
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(playersCount: $selectedPlayersCount)
        }
        .onChange(of: selectedPlayersCount) { oldValue, newValue in
            // При изменении количества игроков запускаем новую игру
            vm.startNewGame(playersCount: newValue)
        }
        .onAppear {
            // Инициализируем выбранное количество игроков
            selectedPlayersCount = vm.players.count
        }
    }
    
    // MARK: - Header View
    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("current_turn".localized)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 8) {
                    Circle()
                        .fill(vm.players[vm.currentPlayerIndex].color)
                        .frame(width: 16, height: 16)
                    
                    Text(vm.players[vm.currentPlayerIndex].name)
                        .font(.headline)
                        .fontWeight(.bold)
                }
            }
            
            Spacer()
            
            HStack(spacing: 16) {
                Button(action: { showHistory = true }) {
                    Image(systemName: "trophy")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
                
                Button(action: { showSettings = true }) {
                    Image(systemName: "gearshape")
                        .font(.title3)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
    
    // MARK: - Players Grid View
    private var playersGridView: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Players (\(vm.players.count))")
                .font(.headline)
                .padding(.horizontal, 4)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                ForEach(vm.players) { player in
                    PlayerInfoView(
                        player: player,
                        isCurrent: player.id == vm.players[vm.currentPlayerIndex].id
                    )
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
    
    // MARK: - Game Controls View
    private var gameControlsView: some View {
        VStack(spacing: 16) {
            // Dice
            DiceView(
                value: vm.diceValue,
                isRolling: vm.isRollingDice,
                onTap: vm.rollDice
            )
            .disabled(vm.isGameFinished || vm.isRollingDice)
            
            // Buttons
            HStack(spacing: 12) {
                Button(action: vm.rollDice) {
                    HStack {
                        Image(systemName: "dice")
                        Text("roll_dice".localized)
                    }
                    .font(.headline)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                }
                .buttonStyle(.borderedProminent)
                .disabled(vm.isGameFinished || vm.isRollingDice)
                
                Button("new_game".localized) {
                    vm.startNewGame(playersCount: selectedPlayersCount)
                }
                .font(.headline)
                .fontWeight(.semibold)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            
            // Winner announcement
            if vm.isGameFinished {
                WinnerView(winner: vm.players[vm.currentPlayerIndex].name)
                    .padding(.top, 8)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 2)
    }
    
    // MARK: - Recent Moves View
    private var recentMovesView: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("recent_moves".localized)
                    .font(.headline)
                
                Spacer()
                
                if !vm.recentMoves.isEmpty {
                    Text("\(vm.recentMoves.count)")
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(8)
                }
            }
            
            if vm.recentMoves.isEmpty {
                Text("no_moves_yet".localized)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.vertical, 20)
            } else {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(vm.recentMoves) { move in
                            HStack(alignment: .center, spacing: 12) {
                                Image(systemName: moveIcon(for: move.text))
                                    .font(.system(size: 14))
                                    .foregroundColor(moveColor(for: move.text))
                                    .frame(width: 20)
                                
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(move.text)
                                        .font(.subheadline)
                                        .foregroundColor(.primary)
                                        .lineLimit(2)
                                        .fixedSize(horizontal: false, vertical: true)
                                    
                                    Text(timeString(from: move.timestamp))
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                            }
                            .padding(12)
                            .background(moveBackgroundColor(for: move))
                            .cornerRadius(10)
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(moveBorderColor(for: move), lineWidth: 1)
                            )
                        }
                    }
                }
                .frame(maxHeight: 200)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
    
    // MARK: - Helper Methods
    private func moveIcon(for moveText: String) -> String {
        if moveText.contains("rolled") { return "dice" }
        if moveText.contains("ladder") { return "arrow.up" }
        if moveText.contains("snake") { return "arrow.down" }
        if moveText.contains("wins") { return "trophy" }
        return "circle.fill"
    }
    
    private func moveColor(for moveText: String) -> Color {
        if moveText.contains("rolled") { return .blue }
        if moveText.contains("ladder") { return .green }
        if moveText.contains("snake") { return .red }
        if moveText.contains("wins") { return .orange }
        return .gray
    }
    
    private func moveBackgroundColor(for move: GameMove) -> Color {
        guard let playerId = move.playerId,
              let player = vm.players.first(where: { $0.id == playerId }) else {
            return Color(.systemGray6)
        }
        return player.color.opacity(0.1)
    }
    
    private func moveBorderColor(for move: GameMove) -> Color {
        guard let playerId = move.playerId,
              let player = vm.players.first(where: { $0.id == playerId }) else {
            return Color.clear
        }
        return player.color.opacity(0.3)
    }
    
    private func timeString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        return formatter.string(from: date)
    }
}
