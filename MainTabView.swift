import SwiftUI

struct MainTabView: View {

    @StateObject private var viewModel = JournalViewModel()
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {

            NavigationStack {
                HomeView(selectedTab: $selectedTab)
                    .globalToolbar()
            }
            .environmentObject(viewModel)
            .tabItem {
                Image(systemName: "house")
                Text("Journal")
            }
            .tag(0)

            NavigationStack {
                InsightsView()
                    .globalToolbar()
            }
            .environmentObject(viewModel)
            .tabItem {
                Image(systemName: "chart.line.uptrend.xyaxis")
                Text("Insights")
            }
            .tag(1)

            NavigationStack {
                ArchiveView()
                    .globalToolbar()
            }
            .environmentObject(viewModel)
            .tabItem {
                Image(systemName: "book")
                Text("Archive")
            }
            .tag(2)

            NavigationStack {
                ResilienceLabView()
                    .globalToolbar()
            }
            .environmentObject(viewModel)
            .tabItem {
                Image(systemName: "waveform.path.ecg")
                Text("Lab")
            }
            .tag(3)
        }
        .tint(.purple)
    }
}
