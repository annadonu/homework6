import SwiftUI

struct WinnerView: View {
    let winner: String
    
    @State private var scale = 1.0
    @State private var rotation = 0.0
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 40))
                .foregroundColor(.yellow)
                .rotationEffect(.degrees(rotation))
                .scaleEffect(scale)
            
            Text("winner".localized)
                .font(.headline)
                .foregroundColor(.secondary)
            
            Text(winner)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.yellow, lineWidth: 3)
        )
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                scale = 1.2
            }
            
            withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: false)) {
                rotation = 360
            }
            
            // Возвращаем масштаб обратно
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                    scale = 1.0
                }
            }
        }
    }
}
