import SwiftUI

struct JumpAnimationView: View {
    let from: CGPoint
    let to: CGPoint
    let color: Color
    
    @State private var progress: CGFloat = 0.0
    @State private var scale: CGFloat = 1.0
    
    var body: some View {
        Canvas { context, size in
            let path = Path { path in
                path.move(to: from)
                path.addQuadCurve(
                    to: to,
                    control: CGPoint(
                        x: (from.x + to.x) / 2,
                        y: min(from.y, to.y) - 50
                    )
                )
            }
            
            let dashedPath = path.strokedPath(
                .init(
                    lineWidth: 4,
                    dash: [5, 5],
                    dashPhase: progress * 100
                )
            )
            
            context.stroke(
                dashedPath,
                with: .color(color.opacity(0.8)),
                lineWidth: 4
            )
            
            // Анимированная точка
            let point = path.trimmedPath(from: 0, to: progress).currentPoint ?? from
            context.fill(
                Path(ellipseIn: CGRect(
                    x: point.x - 8,
                    y: point.y - 8,
                    width: 16,
                    height: 16
                )),
                with: .color(color)
            )
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0)) {
                progress = 1.0
            }
            
            withAnimation(.easeInOut(duration: 0.3).repeatCount(3, autoreverses: true)) {
                scale = 1.2
            }
        }
    }
}
