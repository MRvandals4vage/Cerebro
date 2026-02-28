import SwiftUI

struct DS {

    static let background = Color(red: 0.96, green: 0.97, blue: 0.98)
    
    static let primaryGradient = LinearGradient(
        colors: [
            Color(red: 0.32, green: 0.16, blue: 0.90),
            Color(red: 0.55, green: 0.25, blue: 0.95)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )
    
    static let cardCorner: CGFloat = 26
}

extension DS {
    struct Typography {
        // Replace with your actual PostScript names if different
        static let serifName = "YourSerifOTF-Name"
        static let sansName = "YourSansOTF-Name"

        static func serif(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
            Font.custom(serifName, size: size).weight(weight)
        }

        static func sans(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
            Font.custom(sansName, size: size).weight(weight)
        }
    }
}
