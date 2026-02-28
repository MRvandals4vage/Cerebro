//
//  InsightCardView.swift
//  Cerebro
//
//  Created by Ishaan Upponi on 22/02/26.
//


import SwiftUI

struct InsightCardView: View {
    
    let title: String
    let value: String
    let systemImage: String
    
    var body: some View {
        VStack(spacing: 12) {
            
            Image(systemName: systemImage)
                .font(.title2)
                .padding()
                .background(Color.blue.opacity(0.1))
                .clipShape(Circle())
            
            Text(title.uppercased())
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.title3)
                .bold()
        }
        .frame(width: 150, height: 150)
        .background(
            RoundedRectangle(cornerRadius: DS.cardCorner)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 20, y: 10)
        )
    }
}