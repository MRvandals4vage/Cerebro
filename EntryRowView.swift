import SwiftUI

struct EntryRowView: View {
    
    let entry: JournalEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            
            // Top Row (Date + Sentiment)
            HStack {
                
                Text(formattedDate)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Spacer()
                
                Text(entry.sentiment.uppercased())
                    .font(.caption2.bold())
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(
                        Capsule()
                            .fill(badgeColor.opacity(0.15))
                    )
                    .foregroundColor(badgeColor)
            }
            
            // Reflection Text
            Text(entry.text)
                .font(.body)
                .foregroundColor(.black.opacity(0.85))
                .lineLimit(3)
            
            // Emotional Intensity Bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.gray.opacity(0.15))
                        .frame(height: 6)
                    
                    Capsule()
                        .fill(badgeColor)
                        .frame(
                            width: geo.size.width * normalizedScore,
                            height: 6
                        )
                }
            }
            .frame(height: 6)
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 22)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.06),
                        radius: 10,
                        x: 0,
                        y: 6)
        )
    }
    
    // MARK: - Helpers
    
    private var badgeColor: Color {
        switch entry.score {
        case 60...100:
            return .green
        case 20..<60:
            return .blue
        case -20..<20:
            return .gray
        case -60..<(-20):
            return .orange
        default:
            return .red
        }
    }
    
    private var normalizedScore: CGFloat {
        let clamped = max(-100, min(100, entry.score))
        return CGFloat((Double(clamped) + 100.0) / 200.0)
    }
    
    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: entry.date)
    }
}
