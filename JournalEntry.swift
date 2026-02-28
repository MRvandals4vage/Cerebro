import Foundation

struct JournalEntry: Identifiable, Codable {
    let id: UUID
    let text: String
    let sentiment: String
    let score: Double      // rawScore (-1...1)
    let date: Date

    init(text: String, sentiment: String, score: Double, date: Date) {
        self.id = UUID()
        self.text = text
        self.sentiment = sentiment
        self.score = score
        self.date = date
            }
}
