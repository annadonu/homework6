import SwiftUI

struct DiceView: View {
    let value: Int
    let isRolling: Bool
    let onTap: () -> Void
    
    @State private var rotation = 0.0
    
    var body: some View {
        Button(action: {
            if !isRolling {
                onTap()
            }
        }) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(diceColor)
                    .frame(width: 70, height: 70)
                    .shadow(color: .black.opacity(0.3), radius: isRolling ? 6 : 3, x: 0, y: isRolling ? 4 : 2)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.blue, lineWidth: isRolling ? 3 : 2)
                    )
                
                if isRolling {
                    ProgressView()
                        .scaleEffect(1.0)
                        .tint(.white)
                } else {
                    Text("\(value)")
                        .font(.system(size: 28, weight: .black))
                        .foregroundColor(.white)
                }
            }
            .rotation3DEffect(.degrees(rotation), axis: (x: 1, y: 1, z: 0))
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(isRolling)
        .onChange(of: isRolling) { oldValue, newValue in
            if newValue {
                withAnimation(.easeInOut(duration: 0.15).repeatCount(8, autoreverses: true)) {
                    rotation += 360
                }
            }
        }
        .scaleEffect(isRolling ? 1.1 : 1.0)
    }
    
    private var diceColor: Color {
        isRolling ? .orange : .blue
    }
}
