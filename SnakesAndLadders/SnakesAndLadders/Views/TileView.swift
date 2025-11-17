import SwiftUI

struct TileView: View {
    let tile: Tile?
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(tileColor)
                .border(Color.gray.opacity(0.3), width: 0.5)
            
            if let tile = tile {
                VStack(spacing: 1) {
                    Text("\(tile.index)")
                        .font(.system(size: 7, weight: .medium))
                        .foregroundColor(textColor)
                    
                    if tile.jumpTo != nil { // Исправлено: проверка на наличие jumpTo
                        Image(systemName: tile.type == .ladder ? "arrow.up" : "arrow.down")
                            .font(.system(size: 8))
                            .foregroundColor(tile.type == .ladder ? .green : .red)
                    }
                }
            }
        }
    }
    
    private var tileColor: Color {
        guard let tile = tile else { return Color(.systemGray6) }
        
        switch tile.type {
        case .ladder:
            return Color.green.opacity(0.3)
        case .snake:
            return Color.red.opacity(0.3)
        case .normal:
            return tile.index % 2 == 0 ? Color(.systemBackground) : Color(.systemGray6).opacity(0.5)
        }
    }
    
    private var textColor: Color {
        guard let tile = tile else { return .primary }
        return tile.type == .normal ? .primary : .white
    }
}
