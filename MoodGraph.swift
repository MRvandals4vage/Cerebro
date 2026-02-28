import SwiftUI

struct MoodGraph: View {
    
    @EnvironmentObject var viewModel: JournalViewModel
    
    var body: some View {
        GeometryReader { geo in
            
            let width = geo.size.width
            let height = geo.size.height
            
            let points = viewModel.weeklyTrend
            let normalized = points.map { $0.score }
            
            ZStack {
                
                // Background card
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
                
                if normalized.count > 1 {
                    
                    Path { path in
                        
                        let spacing = width / CGFloat(normalized.count - 1)
                        
                        for (index, value) in normalized.enumerated() {
                            
                            let x = CGFloat(index) * spacing
                            let y = height - (height * CGFloat(value))
                            
                            if index == 0 {
                                path.move(to: CGPoint(x: x, y: y))
                            } else {
                                path.addLine(to: CGPoint(x: x, y: y))
                            }
                        }
                    }
                    .stroke(
                        LinearGradient(
                            colors: [.purple, .pink],
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        lineWidth: 3
                    )
                    
                    // Dots
                    ForEach(Array(normalized.enumerated()), id: \.offset) { index, value in
                        
                        let spacing = width / CGFloat(normalized.count - 1)
                        let x = CGFloat(index) * spacing
                        let y = height - (height * CGFloat(value))
                        
                        Circle()
                            .fill(Color.purple)
                            .frame(width: 8, height: 8)
                            .position(x: x, y: y)
                    }
                }
                
                // Empty State
                if normalized.isEmpty {
                    Text("No data yet")
                        .foregroundColor(.gray)
                }
            }
        }
    }
}
