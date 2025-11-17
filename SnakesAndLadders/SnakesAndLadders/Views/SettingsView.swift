import SwiftUI

struct SettingsView: View {
    @Binding var playersCount: Int
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("game_settings".localized)) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("number_of_players".localized)
                            .font(.headline)
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 12) {
                            ForEach(2...6, id: \.self) { count in
                                Button(action: {
                                    playersCount = count
                                    dismiss()
                                }) {
                                    Text("\(count)")
                                        .font(.title2)
                                        .fontWeight(.bold)
                                        .frame(maxWidth: .infinity)
                                        .padding()
                                        .background(count == playersCount ? Color.blue : Color(.systemGray5))
                                        .foregroundColor(count == playersCount ? .white : .primary)
                                        .cornerRadius(10)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                
                Section(header: Text("current_settings".localized)) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("current_players".localized)
                            Spacer()
                            Text("\(playersCount)")
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                        }
                    }
                }
                
                Section(header: Text("about".localized)) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("snakes_ladders_rules".localized)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("settings".localized)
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
