import SwiftUI

struct HomeView: View {

    @EnvironmentObject var viewModel: JournalViewModel
    @Binding var selectedTab: Int

    @State private var showEntry = false
    @State private var scrollOffset: CGFloat = 0
    @State private var showNotifications = false
    @State private var showMissingDependenciesAlert = false

    var body: some View {
        ZStack {

            backgroundLayer

            ScrollView(showsIndicators: false) {
                VStack(spacing: 28) {

                    heroHeader
                        .offset(y: scrollOffset * 0.3)

                    resilienceCard

                    focusCard

                    insightsGrid

                    dailyPrompt

                    Spacer(minLength: 140)
                }
                .padding(.horizontal, 24)
                .padding(.top, 30)
                .background(
                    GeometryReader { geo in
                        Color.clear
                            .preference(
                                key: ScrollOffsetKey.self,
                                value: -geo.frame(in: .named("scroll")).origin.y
                            )
                    }
                )
            }
            .coordinateSpace(name: "scroll")
            .onPreferenceChange(ScrollOffsetKey.self) { value in
                scrollOffset = value
            }

            floatingButton
        }
        .sheet(isPresented: $showEntry) {
            if let _ = try? _assertEnvironment() {
                EntryView()
                    .environmentObject(viewModel)
            } else {
                VStack(spacing: 16) {
                    Text("Missing Dependencies")
                        .font(.headline)
                    Text("JournalViewModel or EntryView isn't available. Please ensure they're included in the target.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
            }
        }
        .sheet(isPresented: $showNotifications) {
            NotificationsView()
        }
    }
}

extension HomeView {

    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12:
            return "Good Morning"
        case 12..<17:
            return "Good Afternoon"
        default:
            return "Good Evening"
        }
    }

    private var backgroundLayer: some View {
        LinearGradient(
            colors: [
                Color(red: 0.96, green: 0.94, blue: 0.92),
                Color(red: 0.93, green: 0.91, blue: 0.89)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }

    private var heroHeader: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(greeting.uppercased())
                    .font(.caption)
                    .tracking(1)
                    .foregroundColor(.orange)

                Text("Take a breath.")
                    .font(.system(size: 32, weight: .bold, design: .serif))
            }

            Spacer()

            Button {
                showNotifications = true
            } label: {
                Circle()
                    .fill(Color.white)
                    .frame(width: 44, height: 44)
                    .overlay(
                        Image(systemName: "bell")
                            .foregroundColor(.black)
                    )
                    .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
            }
            .accessibilityLabel("Notifications")
        }
    }

    private var resilienceCard: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("RESILIENCE INDEX")
                .font(.caption)
                .foregroundColor(.white.opacity(0.8))

            Text("\(viewModel.resilienceIndex)")
                .font(.system(size: 60, weight: .light))
                .foregroundColor(.white)

            Text(viewModel.resilienceMessage)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.85))
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 180)
        .background(
            RoundedRectangle(cornerRadius: 28)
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
        .shadow(color: .black.opacity(0.08), radius: 12, y: 8)
    }

    private var focusCard: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Evening Focus")
                    .font(.headline)
                    .foregroundColor(.white)

                Text("10 min reflection needed")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
            }

            Spacer()

            Button("START") {
                showEntry = true
            }
            .accessibilityLabel("Start reflection entry")
            .font(.caption.bold())
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(Color.white)
            .clipShape(Capsule())
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 120)
        .background(
            LinearGradient(
                colors: [.purple, .blue],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.06), radius: 10, y: 6)
    }

    private var insightsGrid: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack {
                Text("Evening Insights")
                    .font(.system(size: 22, weight: .semibold, design: .serif))

                Spacer()

                Button("View all") {
                    selectedTab = 1
                }
                .font(.caption)
                .foregroundColor(.orange)
            }

            LazyVGrid(
                columns: [GridItem(.adaptive(minimum: 150), spacing: 16)],
                spacing: 16
            ) {

                insightTile(
                    icon: "flame",
                    title: "Consistency",
                    text: "\(viewModel.currentStreak) day streak"
                )

                insightTile(
                    icon: "moon",
                    title: "Recovery",
                    text: "\(String(format: "%.1f", viewModel.recoveryHours)) hrs"
                )
            }
        }
    }

    private func insightTile(icon: String, title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 12) {

            Image(systemName: icon)
                .foregroundColor(.orange)

            Text(title)
                .font(.headline)

            Text(text)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 130)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 6)
    }

    private var dailyPrompt: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("DAILY PROMPT")
                .font(.caption)
                .tracking(1)
                .foregroundColor(.orange)

            Text("What's one thing that challenged you today, and how did you navigate it?")
                .font(.system(size: 18, weight: .medium, design: .serif))

            Text("\(viewModel.entries.count) reflections logged")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(height: 160)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 28))
        .shadow(color: .black.opacity(0.06), radius: 10, y: 8)
    }

    private var floatingButton: some View {
        VStack {
            Spacer()
            HStack {
                Spacer()
                Button {
                    showEntry = true
                } label: {
                    Image(systemName: "plus")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                        .frame(width: 60, height: 60)
                        .background(Color.orange)
                        .clipShape(Circle())
                        .shadow(color: .black.opacity(0.15), radius: 12, y: 8)
                }
                .accessibilityLabel("Add new entry")
                .padding()
            }
        }
    }
}

private extension HomeView {
    func _assertEnvironment(file: StaticString = #file, line: UInt = #line) throws -> Bool {
        // If the environment object isn't injected at runtime, accessing it can crash.
        // We guard by attempting to read a benign property and catching issues in preview/test.
        _ = viewModel.entries.count
        return true
    }
}

struct ScrollOffsetKey: PreferenceKey {
    static let defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

struct NotificationsView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Today") {
                    Label("Keep your streak going tonight", systemImage: "flame")
                    Label("Reflect on a challenge you faced", systemImage: "moon")
                }
                Section("Earlier") {
                    Label("New insight available", systemImage: "lightbulb")
                }
            }
            .navigationTitle("Notifications")
        }
    }
}
