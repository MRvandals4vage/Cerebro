import SwiftUI

struct InsightsView: View {

    @EnvironmentObject var viewModel: JournalViewModel
    @State private var showFullReport = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {

                header

                scoreRing

                weeklyTrendCard

                insightCard

                Button {
                    showFullReport = true
                } label: {
                    Text("Explore Full Report")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.purple, .blue],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(16)
                }
            }
            .padding()
        }
        .navigationDestination(isPresented: $showFullReport) {
            ResilienceLabView()
                .environmentObject(viewModel)
        }
    }
}

private extension InsightsView {

    var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Resilience Lab")
                .font(.system(size: 28, weight: .bold))

            Text("Understanding your emotional growth")
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    var scoreRing: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: 16)

            Circle()
                .trim(from: 0,
                      to: min(CGFloat(viewModel.resilienceIndex) / 100, 1))
                .stroke(
                    LinearGradient(
                        colors: [.orange, .yellow],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    style: StrokeStyle(lineWidth: 16, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))

            VStack {
                Text("\(viewModel.resilienceIndex)")
                    .font(.system(size: 36, weight: .bold))
                Text("Score")
                    .foregroundColor(.gray)
            }
        }
        .frame(height: 180)
    }

    var weeklyTrendCard: some View {
        VStack(alignment: .leading) {
            Text("Weekly Mood Trend")
                .font(.headline)

            MoodGraph()
                .frame(height: 120)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.systemGray6))
        )
    }

    var insightCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Cognitive Insight")
                .font(.headline)

            Text(viewModel.trendMessage)
                .foregroundColor(.white)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [.orange.opacity(0.9), .yellow.opacity(0.5)],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
        )
        .foregroundColor(.white)
    }
}
