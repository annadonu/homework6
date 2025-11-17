import SwiftUI

struct StatsView: View {
    let stats: GameStats
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 16) {
                    StatCard(title: "total_games".localized, value: "\(stats.gamesPlayed)", icon: "trophy")
                    
                    StatCard(title: "total_moves".localized, value: "\(stats.totalMoves)", icon: "dice")
                    
                    if !stats.winsPerPlayer.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("win_leaderboard".localized)
                                .font(.headline)
                            
                            ForEach(Array(stats.winsPerPlayer.sorted { $0.value > $1.value }), id: \.key) { player, wins in
                                HStack {
                                    Text(player)
                                        .font(.subheadline)
                                    
                                    Spacer()
                                    
                                    Text("\(wins) " + (wins == 1 ? "win".localized : "wins".localized))
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                                .padding(8)
                                .background(Color(.systemGray6))
                                .cornerRadius(8)
                            }
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                    }
                }
                .padding()
            }
            .navigationTitle("statistics".localized)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("done".localized) {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            VStack(alignment: .leading) {
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(value)
                    .font(.title2)
                    .fontWeight(.bold)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
    }
}
