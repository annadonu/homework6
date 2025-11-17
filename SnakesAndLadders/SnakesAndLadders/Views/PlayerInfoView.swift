import SwiftUI

struct PlayerInfoView: View {
    let player: Player
    let isCurrent: Bool
    
    var body: some View {
        VStack(spacing: 6) {
            ZStack {
                Circle()
                    .fill(player.color)
                    .frame(width: 44, height: 44)
                
                Circle()
                    .stroke(isCurrent ? Color.white : Color.clear, lineWidth: 3)
                    .frame(width: 50, height: 50)
                
                Text(String(player.name.prefix(1)))
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
            }
            
            Text("\(player.position)")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.primary)
            
            Text(player.name)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.secondary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
        }
        .padding(10)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isCurrent ? player.color : Color.clear, lineWidth: 3)
        )
        .scaleEffect(isCurrent ? 1.05 : 1.0)
        .animation(.spring(response: 0.3), value: isCurrent)
    }
}
