import SwiftUI

struct HistoryView: View {
    let results: [GameResult]
    @Environment(\.dismiss) private var dismiss
    @State private var showStats = false
    @State private var storage = GameStorage() // Изменено с @StateObject на @State
    
    var body: some View {
        NavigationView {
            VStack {
                if results.isEmpty {
                    emptyStateView
                } else {
                    statsHeaderView
                    
                    List {
                        ForEach(results) { result in
                            GameResultRow(result: result)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("game_history".localized)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("stats".localized) {
                        showStats = true
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("done".localized) {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showStats) {
                StatsView(stats: storage.loadStats())
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "trophy.slash")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            
            Text("no_games_played".localized)
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text("play_first_game".localized)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
    
    private var statsHeaderView: some View {
        VStack(spacing: 8) {
            Text("total_games".localized + ": \(results.count)")
                .font(.headline)
            
            if let lastGame = results.first {
                Text("last_winner".localized + ": \(lastGame.winnerName)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
        .padding(.horizontal)
    }
}

struct GameResultRow: View {
    let result: GameResult
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(result.winnerName)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Spacer()
                
                HStack(spacing: 8) {
                    Text("\(result.playersCount) " + (result.playersCount == 1 ? "player".localized : "players".localized))
                        .font(.caption)
                        .padding(4)
                        .background(Color.blue.opacity(0.2))
                        .cornerRadius(4)
                    
                    Text("\(result.moves) " + "moves".localized)
                        .font(.caption)
                        .padding(4)
                        .background(Color.green.opacity(0.2))
                        .cornerRadius(4)
                }
            }
            
            HStack {
                Text(formattedDate(result.date))
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                if result.moves < 20 {
                    Text("quick_win".localized)
                        .font(.caption2)
                        .padding(4)
                        .background(Color.orange.opacity(0.2))
                        .cornerRadius(4)
                }
            }
        }
        .padding(.vertical, 4)
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}
