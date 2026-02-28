import Foundation

class JournalStorage {
    
    private let key = "journal_entries"
    
    func save(_ entries: [JournalEntry]) {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    func load() -> [JournalEntry] {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let decoded = try? JSONDecoder().decode([JournalEntry].self, from: data)
        else {
            return []
        }
        
        return decoded
    }
}
