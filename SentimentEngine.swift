import Foundation
import NaturalLanguage

// MARK: - Result Model

public struct SentimentResult {
    public let label: String              // POSITIVE / NEUTRAL / NEGATIVE
    public let rawScore: Double           // -1.0 ... 1.0 (fused)
    public let normalizedScore: Int       // 0 ... 100
    public let confidence: Double         // 0 ... 1
    public let detectedDistortions: [String]
}

// MARK: - Engine

public struct SentimentEngine {

    public init() {}

    // MARK: Configuration

    private let baseLexicon: [String: Double] = [
        // Positive
        "happi": 0.7, "calm": 0.6, "grate": 0.8, "excit": 0.8,
        "optim": 0.6, "progress": 0.6, "better": 0.5,
        "improv": 0.6, "peace": 0.6, "confid": 0.6,

        // Negative
        "sad": -0.6, "hopeless": -0.9, "empti": -0.7,
        "cry": -0.6, "angr": -0.7, "frustrat": -0.6,
        "anxi": -0.7, "worri": -0.6, "stress": -0.6,
        "bad": -0.5, "worse": -0.7, "worst": -0.9,
        "terribl": -0.9, "exhaust": -0.6, "ruin": -0.8
    ]

    private let negations: Set<String> = [
        "not","no","never","nothing","hardly",
        "isnt","don't","cant","wont","didnt","without"
    ]

    private let intensifiers: Set<String> = [
        "very","really","extremely","so","too","super"
    ]

    private let neuralWeight: Double = 0.65
    private let lexiconWeight: Double = 0.35

    // MARK: - Public API

    public func analyze(text: String) -> SentimentResult {

        let cleaned = normalize(text)
        let tokens = tokenize(cleaned)

        let neural = neuralSentiment(for: text)
        let (lexScore, lexStrength) = lexiconSentiment(tokens: tokens)

        let clampedLex = max(-1.0, min(1.0, lexScore))
        let fused = (neuralWeight * neural) + (lexiconWeight * clampedLex)

        let clampedFused = max(-1.0, min(1.0, fused))

        let normalized = Int(((clampedFused + 1.0) / 2.0 * 100.0).rounded())

        let label: String
        switch clampedFused {
        case ..<(-0.2): label = "NEGATIVE"
        case (-0.2)...0.2: label = "NEUTRAL"
        default: label = "POSITIVE"
        }

        let neuralConfidence = abs(neural)
        let confidence = min(1.0,
            neuralConfidence * neuralWeight +
            lexStrength * lexiconWeight
        )

        let distortions = detectDistortions(tokens: tokens)

        return SentimentResult(
            label: label,
            rawScore: clampedFused,
            normalizedScore: normalized,
            confidence: confidence,
            detectedDistortions: distortions
        )
    }

    // MARK: - Neural Sentiment

    private func neuralSentiment(for text: String) -> Double {
        let tagger = NLTagger(tagSchemes: [.sentimentScore])
        tagger.string = text

        let (tag, _) = tagger.tag(
            at: text.startIndex,
            unit: .paragraph,
            scheme: .sentimentScore
        )

        if let raw = tag?.rawValue,
           let value = Double(raw) {
            return max(-1.0, min(1.0, value))
        }

        return 0.0
    }

    // MARK: - Lexicon Sentiment

    private func lexiconSentiment(tokens: [String]) -> (Double, Double) {

        var total: Double = 0
        var strength: Double = 0

        for i in 0..<tokens.count {

            let token = tokens[i]
            var intensity: Double = 1.0

            if i > 0 && intensifiers.contains(tokens[i-1]) {
                intensity *= 1.2
            }

            let negated =
                (i > 0 && negations.contains(tokens[i-1])) ||
                (i > 1 && negations.contains(tokens[i-2]))

            let weight = weightForToken(token)

            if weight != 0 {
                var contribution = weight * intensity
                if negated { contribution *= -1 }

                total += contribution
                strength += abs(contribution)
            }
        }

        let normalizedScore = tanh(total)
        let normalizedStrength = min(1.0, tanh(strength))

        return (normalizedScore, normalizedStrength)
    }

    private func weightForToken(_ token: String) -> Double {
        let lower = token.lowercased()

        for length in stride(from: 8, through: 4, by: -1) {
            if lower.count >= length {
                let key = String(lower.prefix(length))
                if let value = baseLexicon[key] {
                    return value
                }
            }
        }

        return 0
    }

    // MARK: - Distortions

    private func detectDistortions(tokens: [String]) -> [String] {

        var found = Set<String>()

        for token in tokens {
            if ["always","never","nothing","everything"].contains(token) {
                found.insert("All-or-Nothing")
            }

            if token == "disaster" || token == "ruined" {
                found.insert("Catastrophizing")
            }
        }

        return Array(found)
    }

    // MARK: - Text Processing

    private func normalize(_ text: String) -> String {
        let lowered = text.lowercased()
        let cleaned = lowered.replacingOccurrences(
            of: "[^a-zA-Z'\\s]",
            with: " ",
            options: .regularExpression
        )

        return cleaned
            .replacingOccurrences(of: "\\s+", with: " ", options: .regularExpression)
            .trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func tokenize(_ text: String) -> [String] {
        if text.isEmpty { return [] }
        return text.split(separator: " ").map { String($0) }
    }
}	
