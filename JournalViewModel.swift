import Foundation

final class JournalViewModel: ObservableObject {

    // MARK: - Published State

    @Published var entries: [JournalEntry] = []

    // MARK: - Dependencies

    private let storage = JournalStorage()
    private let sentimentEngine = SentimentEngine()

    // MARK: - Init

    init() {
        entries = storage.load()
    }

    // MARK: - Add Entry

    func addEntry(text: String) {

        let result = sentimentEngine.analyze(text: text)

        let entry = JournalEntry(
            text: text,
            sentiment: result.label,
            score: Double(result.normalizedScore), // 0...100
            date: Date()
        )

        entries.append(entry)
        storage.save(entries)
    }

    // MARK: - Weekly Trend

    var weeklyTrend: [MoodPoint] {

        let sorted = entries.sorted { $0.date < $1.date }
        let recent = sorted.suffix(7)

        return recent.map { entry in
            MoodPoint(
                date: entry.date,
                score: entry.score / 100.0 // normalize to 0...1 for graph
            )
        }
    }

    // MARK: - Emotional Trend

    enum EmotionalTrend {
        case improving
        case declining
        case stable
    }

    var recentTrend: EmotionalTrend {
        let trend = weeklyTrend
        guard trend.count >= 2 else { return .stable }

        let first = trend.first!.score
        let last = trend.last!.score

        if last - first > 0.05 {
            return .improving
        } else if first - last > 0.05 {
            return .declining
        } else {
            return .stable
        }
    }

    var trendMessage: String {
        switch recentTrend {
        case .improving:
            return "Emotional state trending upward."
        case .declining:
            return "Downward emotional shift detected."
        case .stable:
            return "Emotional baseline stable."
        }
    }

    // MARK: - Weekly Helpers

    private var weeklyEntries: [JournalEntry] {
        let calendar = Calendar.current
        let now = Date()

        return entries.filter {
            calendar.isDate($0.date, equalTo: now, toGranularity: .weekOfYear)
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }

    // MARK: - Emotional Pattern Detection

    var mostCommonMoodThisWeek: String {
        let week = weeklyEntries
        guard !week.isEmpty else { return "No data" }

        let grouped = Dictionary(grouping: week, by: { $0.sentiment })
        let mostFrequent = grouped.max { $0.value.count < $1.value.count }

        return mostFrequent?.key ?? "No data"
    }

    var mostPositiveDay: String {
        guard let best = weeklyEntries.max(by: { $0.score < $1.score }) else {
            return "No data"
        }
        return formattedDate(best.date)
    }

    var mostDifficultDay: String {
        guard let worst = weeklyEntries.min(by: { $0.score < $1.score }) else {
            return "No data"
        }
        return formattedDate(worst.date)
    }

    var averageRecoveryLag: Double {

        let sorted = entries.sorted { $0.date < $1.date }
        guard sorted.count > 1 else { return 0 }

        var recoveryTimes: [Int] = []
        var negativeIndex: Int?

        for i in 0..<sorted.count {

            if sorted[i].score < 40 { // negative threshold
                negativeIndex = i
            }

            if let neg = negativeIndex,
               sorted[i].score > 60 { // positive threshold

                let days = Calendar.current.dateComponents(
                    [.day],
                    from: sorted[neg].date,
                    to: sorted[i].date
                ).day ?? 0

                recoveryTimes.append(days)
                negativeIndex = nil
            }
        }

        guard !recoveryTimes.isEmpty else { return 0 }

        let total = recoveryTimes.reduce(0, +)
        return Double(total) / Double(recoveryTimes.count)
    }

    // MARK: - Analytics Metrics

    var positivityScore: Double {
        guard !entries.isEmpty else { return 0 }

        let positives = entries.filter { $0.score > 60 }.count
        return Double(positives) / Double(entries.count)
    }

    var negativityScore: Double {
        guard !entries.isEmpty else { return 0 }

        let negatives = entries.filter { $0.score < 40 }.count
        return Double(negatives) / Double(entries.count)
    }

    var stabilityScore: Double {
        guard entries.count > 1 else { return 0 }

        let scores = entries.map { $0.score }
        let mean = scores.reduce(0, +) / Double(scores.count)

        let variance = scores
            .map { pow($0 - mean, 2) }
            .reduce(0, +) / Double(scores.count)

        let maxVariance = 2500.0 // realistic 0...100 variance
        return max(0, 1 - variance / maxVariance)
    }

    var recoveryScore: Double {
        guard entries.count > 2 else { return 0 }

        var upwardMomentum = 0.0

        for i in 1..<entries.count {
            let delta = entries[i].score - entries[i - 1].score
            if delta > 0 {
                upwardMomentum += delta
            }
        }

        return min(1, upwardMomentum / 100.0)
    }

    var resilienceIndex: Int {
        guard !entries.isEmpty else { return 0 }

        let avg = entries.map { $0.score }.reduce(0, +) / Double(entries.count)
        return Int(avg)
    }
    var recoveryHours: Double {
        Double(resilienceIndex) / 20.0
    }

    var resilienceMessage: String {
        switch resilienceIndex {
        case 65...100:
            return "Your emotional regulation is strengthening."
        case 40..<65:
            return "You're building steady recovery patterns."
        default:
            return "Small reflections can significantly improve stability."
        }
    }

    var currentStreak: Int {

        let sorted = entries.sorted { $0.date > $1.date }
        var streak = 0
        var currentDate = Date()

        for entry in sorted {
            if Calendar.current.isDate(entry.date, inSameDayAs: currentDate) {
                streak += 1
                currentDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate)!
            } else {
                break
            }
        }

        return streak
    }
}
