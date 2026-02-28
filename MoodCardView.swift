//
//  MoodCardView.swift
//  Cerebro
//
//  Created by Ishaan Upponi on 22/02/26.
//


import SwiftUI

struct MoodCardView: View {
    
    let moodScore: Int
    let entryCount: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            HStack {
                Text("CURRENT MOOD")
                    .font(.caption)
                    .foregroundColor(.purple)
                
                Spacer()
                
                Text("+5%")
                    .font(.caption)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.green.opacity(0.15))
                    .clipShape(Capsule())
            }
            
            HStack(alignment: .bottom, spacing: 4) {
                Text("\(moodScore)")
                    .font(.system(size: 48, weight: .bold))
                
                Text("/100")
                    .foregroundColor(.gray)
            }
            
            Text("Based on your last \(entryCount) entries")
                .foregroundColor(.gray)
            
            Button(action: {}) {
                Text("View Analysis →")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(DS.primaryGradient)
                    .clipShape(Capsule())
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: DS.cardCorner)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 20, y: 10)
        )
    }
}