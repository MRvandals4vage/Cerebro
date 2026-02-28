//
//  ArchiveView.swift
//  Cerebro
//
//  Created by Ishaan Upponi on 27/02/26.
//


import SwiftUI

struct ArchiveView: View {

    @EnvironmentObject var viewModel: JournalViewModel
    @State private var searchText: String = ""

    var body: some View {
        ZStack {

            LinearGradient(
                colors: [
                    Color(.systemGray6),
                    Color(.systemGray5)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 28) {

                    header

                    emotionalSummaryCard

                    searchBar

                    entriesList
                }
                .padding(.horizontal)
                .padding(.bottom, 40)
            }
        }
        .navigationBarHidden(true)
    }
}

//
// MARK: - HEADER
//

private extension ArchiveView {

    var header: some View {
        VStack(alignment: .leading, spacing: 6) {

            Text("Reflection Archive")
                .font(.system(size: 32, weight: .bold))

            Text("Analyze your emotional evolution")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 20)
    }
}

//
// MARK: - EMOTIONAL SUMMARY CARD
//

private extension ArchiveView {

    var emotionalSummaryCard: some View {
        VStack(alignment: .leading, spacing: 14) {

            Text("Emotional Pattern")
                .font(.headline)

            Text(patternInsight)
                .font(.subheadline)
                .foregroundColor(.secondary)

            HStack(spacing: 12) {
                StatPill(title: "Stability", value: "\(viewModel.stabilityScore)%")
                StatPill(title: "Resilience", value: "\(viewModel.resilienceIndex)")
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.purple.opacity(0.15),
                            Color.blue.opacity(0.15)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

    var patternInsight: String {
        switch viewModel.recentTrend {
        case .improving:
            return "Your recent emotional trajectory is improving."
        case .declining:
            return "A downward emotional shift has been detected."
        case .stable:
            return "Your emotional baseline appears steady."
        }
    }
}

//
// MARK: - SEARCH BAR
//

private extension ArchiveView {

    var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)

            TextField("Search reflections...", text: $searchText)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
        )
    }
}

//
// MARK: - ENTRIES LIST
//

private extension ArchiveView {

    var filteredEntries: [JournalEntry] {
        if searchText.isEmpty {
            return viewModel.entries.sorted { $0.date > $1.date }
        }

        return viewModel.entries
            .filter {
                $0.text.localizedCaseInsensitiveContains(searchText)
            }
            .sorted { $0.date > $1.date }
    }

    var entriesList: some View {
        VStack(spacing: 18) {
            ForEach(filteredEntries) { entry in
                EntryCard(entry: entry)
            }
        }
    }
}

//
// MARK: - ENTRY CARD
//

struct EntryCard: View {

    let entry: JournalEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text(entry.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)

                Spacer()

                sentimentBadge
            }

            Text(entry.text)
                .font(.body)
                .lineLimit(3)

            intensityBar

            Text(microAdvice)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 12, y: 6)
        )
    }

    //
    // MARK: - SENTIMENT COLOR (SCORE BASED)
    //

    private var sentimentColor: Color {
        if entry.score >= 30 {
            return .green
        } else if entry.score <= -30 {
            return .red
        } else {
            return .orange
        }
    }

    private var sentimentBadge: some View {
        Text(entry.sentiment.uppercased())
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(sentimentColor.opacity(0.15))
            .foregroundColor(sentimentColor)
            .clipShape(Capsule())
    }

    //
    // MARK: - INTENSITY BAR
    //

    private var intensityWidth: CGFloat {
        let normalized = (Double(entry.score) + 100) / 200
        return CGFloat(normalized)
    }

    private var intensityBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {

                Capsule()
                    .fill(Color.gray.opacity(0.1))
                    .frame(height: 6)

                Capsule()
                    .fill(sentimentColor)
                    .frame(
                        width: geo.size.width * intensityWidth,
                        height: 6
                    )
            }
        }
        .frame(height: 6)
    }

    //
    // MARK: - MICRO ADVICE
    //

    private var microAdvice: String {
        if entry.score <= -50 {
            return "High emotional strain detected. Consider a grounding reset."
        } else if entry.score < 0 {
            return "Subtle negativity present. Reflect on triggers."
        } else if entry.score > 50 {
            return "Strong positive state. Reinforce this pattern."
        } else {
            return "Emotionally balanced entry."
        }
    }
}

//
// MARK: - STAT PILL
//

struct StatPill: View {

    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.headline)

            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.8))
        )
    }
}