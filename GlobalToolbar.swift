import SwiftUI

struct GlobalToolbar: ViewModifier {

    @EnvironmentObject var themeManager: ThemeManager

    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        themeManager.toggleTheme()
                    } label: {
                        Image(systemName: themeManager.iconName)
                            .font(.system(size: 18, weight: .semibold))
                    }
                }
            }
    }
}

extension View {
    func globalToolbar() -> some View {
        self.modifier(GlobalToolbar())
    }
}
