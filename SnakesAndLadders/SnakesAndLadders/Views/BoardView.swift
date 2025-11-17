import SwiftUI

struct BoardView: View {
    let board: [Tile]
    let players: [Player]
    let currentPlayerIndex: Int
    let showJumpAnimation: Bool
    let jumpFrom: Int
    let jumpTo: Int
    
    private let columns = 10
    
    var body: some View {
        GeometryReader { geo in
            let tileSize = geo.size.width / CGFloat(columns)
            
            ZStack {
                // Game board background
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                
                // Tiles grid
                LazyVGrid(columns: Array(repeating: GridItem(.fixed(tileSize), spacing: 0), count: columns), spacing: 0) {
                    ForEach(0..<board.count, id: \.self) { index in
                        let tile = board[index]
                        TileView(tile: tile) // Используется существующий TileView
                            .frame(width: tileSize, height: tileSize)
                    }
                }
                
                // Players
                ForEach(players) { player in
                    if player.position > 0 && player.position <= board.count {
                        PlayerPieceView(
                            player: player,
                            size: tileSize * 0.3,
                            isCurrent: player.id == players[currentPlayerIndex].id
                        )
                        .position(positionForTile(player.position, tileSize: tileSize))
                        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: player.position)
                    }
                }
                
                // Jump animation
                if showJumpAnimation {
                    JumpAnimationView(
                        from: positionForTile(jumpFrom, tileSize: tileSize),
                        to: positionForTile(jumpTo, tileSize: tileSize),
                        color: players[currentPlayerIndex].color
                    )
                }
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .padding(1)
    }
    
    private func positionForTile(_ position: Int, tileSize: CGFloat) -> CGPoint {
        let index = position - 1
        let row = index / columns
        let col = index % columns
        
        // Snake pattern
        let actualRow = row
        let actualCol = row % 2 == 0 ? col : (columns - 1 - col)
        
        let x = CGFloat(actualCol) * tileSize + tileSize / 2
        let y = CGFloat(actualRow) * tileSize + tileSize / 2
        
        return CGPoint(x: x, y: y)
    }
}
