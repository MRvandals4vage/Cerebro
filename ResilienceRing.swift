import SwiftUI

struct ResilienceRing: View {

    var score: Int
    @State private var animatedScore = 0

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.gray.opacity(0.15), lineWidth: 16)

            Circle()
                .trim(from: 0, to: CGFloat(animatedScore) / 100)
                .stroke(
                    DS.primaryGradient,
                    style: StrokeStyle(lineWidth: 16, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 1.2), value: animatedScore)

            VStack {
                Text("\(animatedScore)")
                    .font(.system(size: 44, weight: .bold))

                Text("SCORE")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .frame(width: 180, height: 180)
        .onAppear {
            for i in 0...score {
                DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.01) {
                    animatedScore = i
                }
            }
        }
    }
}
