//
//  FullReportView.swift
//  Cerebro
//
//  Created by Ishaan Upponi on 24/02/26.
//


import SwiftUI

struct FullReportView: View {

    @EnvironmentObject var viewModel: JournalViewModel

    var body: some View {
        ZStack {
            DS.background.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {

                    Text("Emotional Breakdown")
                        .font(.title.bold())

                    reportMetric("Total Entries",
                                 "\(viewModel.entries.count)")

                    reportMetric("Average Score",
                                 String(format: "%.2f",
                                 averageScore))

                    reportMetric("Longest Streak",
                                 "\(viewModel.currentStreak) days")

                    reportMetric("Resilience Index",
                                 "\(viewModel.resilienceIndex)")
                }
                .padding()
            }
        }
    }

    private var averageScore: Double {
        guard !viewModel.entries.isEmpty else { return 0 }
        return viewModel.entries.map { Double($0.score) }
            .reduce(0, +) / Double(viewModel.entries.count)
    }

    private func reportMetric(_ title: String,
                              _ value: String) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .foregroundColor(.gray)
            Text(value)
                .font(.title2.bold())
        }
        .frame(maxWidth: .infinity,
               alignment: .leading)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white)
        )
    }
}
