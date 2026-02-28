import SwiftUI

final class ThemeManager: ObservableObject {

    enum AppTheme: String, CaseIterable {
        case system
        case light
        case dark
    }

    @Published var selectedTheme: AppTheme = .system

    var colorScheme: ColorScheme? {
        switch selectedTheme {
        case .system:
            return nil
        case .light:
            return .light
        case .dark:
            return .dark
        }
    }

    func toggleTheme() {
        switch selectedTheme {
        case .system:
            selectedTheme = .light
        case .light:
            selectedTheme = .dark
        case .dark:
            selectedTheme = .system
        }
    }

    var iconName: String {
        switch selectedTheme {
        case .system:
            return "circle.lefthalf.filled"
        case .light:
            return "sun.max.fill"
        case .dark:
            return "moon.fill"
        }
    }
}
