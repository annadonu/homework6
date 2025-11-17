import SwiftUI

struct Player: Identifiable, Codable {
    let id: UUID
    var name: String
    var position: Int
    var colorHex: String
    var order: Int

    init(id: UUID = UUID(), name: String, position: Int = 0, colorHex: String, order: Int) {
        self.id = id
        self.name = name
        self.position = position
        self.colorHex = colorHex
        self.order = order
    }

    var color: Color {
        Color(hex: colorHex) ?? .blue
    }
}
