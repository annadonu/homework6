import SwiftUI

extension Color {
    init?(hex: String) {
        var h = hex
        if h.hasPrefix("#") { h.removeFirst() }
        guard h.count == 6, let int = Int(h, radix: 16) else { return nil }
        let r = Double((int >> 16) & 0xFF)/255
        let g = Double((int >> 8) & 0xFF)/255
        let b = Double(int & 0xFF)/255
        self = Color(red: r, green: g, blue: b)
    }

    static func randomHex() -> String {
        let r = Int.random(in: 0...255)
        let g = Int.random(in: 0...255)
        let b = Int.random(in: 0...255)
        return String(format: "%02X%02X%02X", r, g, b)
    }
    
    static func predefinedHex(for index: Int) -> String {
        let colors = [
            "FF6B6B", // Красный
            "4ECDC4", // Бирюзовый
            "45B7D1", // Синий
            "96CEB4", // Зеленый
            "FFEAA7", // Желтый
            "DDA0DD"  // Фиолетовый
        ]
        return colors[(index - 1) % colors.count]
    }
}

extension Array {
    subscript(safe index: Int) -> Element? {
        guard index >= 0 && index < count else { return nil }
        return self[index]
    }
}

extension String {
    var localized: String {
        NSLocalizedString(self, comment: "")
    }
}
