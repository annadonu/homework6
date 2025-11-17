struct Tile: Codable {
    let index: Int
    var jumpTo: Int? 
    var type: TileType {
        guard let jumpTo = jumpTo else { return .normal }
        return jumpTo > index ? .ladder : .snake
    }
}

enum TileType {
    case normal, ladder, snake
}
