import SwiftUI

struct ResilienceLabView: View {

    @EnvironmentObject var viewModel: JournalViewModel
    @EnvironmentObject var themeManager: ThemeManager   // ← ADD THIS

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 28) {
            

                scoreSection

                trendSection

                metricsGrid

                emotionalDistribution
                
                patternSection

                advancedInsightCard
            }
            .padding()
        }
        .navigationTitle("Full Report")
        .navigationBarTitleDisplayMode(.large)
    }
}

private extension ResilienceLabView {

    var scoreSection: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        colors: [.purple, .blue],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(spacing: 12) {
                Text("Resilience Index")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.9))

                Text("\(viewModel.resilienceIndex)")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)

                Text(viewModel.resilienceMessage)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding()
        }
        .frame(height: 200)
    }

    var trendSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Emotional Trend")
                .font(.headline)

            MoodGraph()
                .frame(height: 140)

            Text(viewModel.trendMessage)
                .foregroundColor(.gray)
        }
    }

    var metricsGrid: some View {
        VStack(spacing: 16) {

            HStack(spacing: 16) {
                metricCard(title: "Stability",
                           value: "\(viewModel.stabilityScore)%")

                metricCard(title: "Positivity",
                           value: String(format: "%.0f%%", viewModel.positivityScore))
            }

            HStack(spacing: 16) {
                metricCard(title: "Recovery Rate",
                           value: String(format: "%.0f%%", viewModel.recoveryScore))

                metricCard(title: "Current Streak",
                           value: "\(viewModel.currentStreak)")
            }
        }
    }

    func metricCard(title: String, value: String) -> some View {
        VStack(spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.white)

            Text(value)
                .font(.system(size: 25, weight: .bold))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.orange,
                            Color(red: 0.95, green: 0.55, blue: 0.25)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
    }

    var emotionalDistribution: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("Emotional Distribution")
                .font(.headline)

            HStack {
                distributionBar(
                    title: "Positive",
                    value: viewModel.positivityScore / 100,
                    color: .green
                )

                distributionBar(
                    title: "Negative",
                    value: 1 - (viewModel.positivityScore / 100),
                    color: .red
                )
            }
        }
    }

    func distributionBar(title: String,
                         value: Double,
                         color: Color) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.2))

                    RoundedRectangle(cornerRadius: 10)
                        .fill(color)
                        .frame(width: geo.size.width * value)
                }
            }
            .frame(height: 14)
        }
    }

    var advancedInsightCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Advanced Insight")
                .font(.headline)
                .foregroundColor(.white)

            Text("""
Your emotional variance suggests \(viewModel.trendMessage.lowercased())

Maintaining consistent reflection frequency may improve long-term stability.
""")
            .foregroundColor(.white)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [.purple, .blue],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ) )
        )
    }

    var themeSelector: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Appearance")
                .font(.headline)

            HStack(spacing: 12) {
                themeButton(for: .system)
                themeButton(for: .light)
                themeButton(for: .dark)
            }
        }
    }

    func themeButton(for theme: ThemeManager.AppTheme) -> some View {
        let isSelected = themeManager.selectedTheme == theme

        return Button {
            themeManager.selectedTheme = theme
        } label: {
            Text(theme.rawValue.capitalized)
                .font(.subheadline)
                .foregroundColor(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    isSelected
                    ? Color.purple
                    : Color(.systemGray5)
                )
                .cornerRadius(12)
        }
    }
    private var patternSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            Text("Emotional Pattern Detection")
                .font(.headline)
            
            patternRow(title: "Most Common Mood",
                       value: viewModel.mostCommonMoodThisWeek)
            
            patternRow(title: "Most Positive Day",
                       value: viewModel.mostPositiveDay)
            
            patternRow(title: "Most Difficult Day",
                       value: viewModel.mostDifficultDay)
            
            patternRow(title: "Avg Recovery Lag",
                       value: String(format: "%.1f days", viewModel.averageRecoveryLag))
        }
    }
    
    private func patternRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
        }
    }
}
