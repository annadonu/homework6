import SwiftUI

struct PlayerPieceView: View {
    let player: Player
    let size: CGFloat
    let isCurrent: Bool
    
    @State private var pulse = false
    
    var body: some View {
        ZStack {
            // Внешнее кольцо для текущего игрока
            if isCurrent {
                Circle()
                    .stroke(player.color, lineWidth: 3)
                    .frame(width: size + 8, height: size + 8)
                    .scaleEffect(pulse ? 1.1 : 1.0)
                    .opacity(pulse ? 0.5 : 1.0)
            }
            
            // Основная фишка игрока
            Circle()
                .fill(player.color)
                .frame(width: size, height: size)
                .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 2)
            
            // Внутренний круг
            Circle()
                .stroke(Color.white, lineWidth: 2)
                .frame(width: size, height: size)
            
            // Инициал игрока
            Text(String(player.name.prefix(1)))
                .font(.system(size: size * 0.4, weight: .bold))
                .foregroundColor(.white)
        }
        .onAppear {
            if isCurrent {
                withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: true)) {
                    pulse.toggle()
                }
            }
        }
        .onChange(of: isCurrent) { oldValue, newValue in
            if newValue {
                withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: true)) {
                    pulse.toggle()
                }
            } else {
                pulse = false
            }
        }
    }
}
