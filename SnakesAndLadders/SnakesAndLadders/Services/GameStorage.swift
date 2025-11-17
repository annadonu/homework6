import Foundation

final class GameStorage {
    private let resultsKey = "snl_game_results_v2"
    private let statsKey = "snl_game_stats_v1"
    
    // Сохранение результатов
    func saveResult(_ result: GameResult) {
        var results = loadResults()
        results.insert(result, at: 0)
        
        if results.count > 50 {
            results = Array(results.prefix(50))
        }
        
        if let data = try? JSONEncoder().encode(results) {
            UserDefaults.standard.set(data, forKey: resultsKey)
        }
        
        // Обновляем статистику
        updateStats(with: result)
    }
    
    // Загрузка результатов
    func loadResults() -> [GameResult] {
        guard let data = UserDefaults.standard.data(forKey: resultsKey),
              let results = try? JSONDecoder().decode([GameResult].self, from: data)
        else { return [] }
        
        return results
    }
    
    // Статистика
    private func updateStats(with result: GameResult) {
        var stats = loadStats()
        stats.gamesPlayed += 1
        stats.totalMoves += result.moves
        stats.winsPerPlayer[result.winnerName, default: 0] += 1
        
        if let data = try? JSONEncoder().encode(stats) {
            UserDefaults.standard.set(data, forKey: statsKey)
        }
    }
    
    func loadStats() -> GameStats {
        guard let data = UserDefaults.standard.data(forKey: statsKey),
              let stats = try? JSONDecoder().decode(GameStats.self, from: data)
        else { return GameStats() }
        
        return stats
    }
    
    func clear() {
        UserDefaults.standard.removeObject(forKey: resultsKey)
        UserDefaults.standard.removeObject(forKey: statsKey)
    }
}
