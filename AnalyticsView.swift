import SwiftUI

struct AnalyticsView: View {
    
    @EnvironmentObject var viewModel: JournalViewModel
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.96, green: 0.94, blue: 0.92),
                    Color(red: 0.93, green: 0.91, blue: 0.89)
                ],
                startPoint: .top,
                endPoint: .bottom
            ).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 28) {
                    
                    statCard("Total Reflections", "\(viewModel.entries.count)")
                    statCard("Positive Ratio", "\(positivePercentage)%")
                    statCard("Average Words", "\(averageWords)")
                    statCard("Current Mood Index", "\(moodIndex)")
                }
                .padding()
            }
        }
        .navigationTitle("Your Growth")
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Your Growth")
                    .font(DS.Typography.serif(20, weight: .semibold))
            }
        }
    }
    
    private var positivePercentage: Int {
        guard !viewModel.entries.isEmpty else { return 0 }
        let positives = viewModel.entries.filter { $0.score > 0 }.count
        return Int(Double(positives) / Double(viewModel.entries.count) * 100)
    }
    
    private var averageWords: Int {
        guard !viewModel.entries.isEmpty else { return 0 }
        let totalWords = viewModel.entries.map {
            $0.text.split { $0.isWhitespace }.count
        }.reduce(0, +)
        return totalWords / viewModel.entries.count
    }
    
    private var moodIndex: Int {
        guard !viewModel.entries.isEmpty else { return 0 }
        let total = viewModel.entries.map { $0.score }.reduce(0, +)
        return Int((Double(total) / Double(viewModel.entries.count)) * 100)
    }
    
    private func statCard(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(DS.Typography.sans(13, weight: .medium))
                .foregroundColor(.gray)
            Text(value)
                .font(DS.Typography.serif(34, weight: .bold))
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 130)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 26))
        .shadow(color: .black.opacity(0.06), radius: 10, y: 8)
    }
}

#Preview {
    AnalyticsView()
        .environmentObject(JournalViewModel())
}
