import Foundation

struct MoodPoint: Identifiable {
    
    let id = UUID()
    let date: Date
    let score: Double   // normalized 0 → 1
    
}
