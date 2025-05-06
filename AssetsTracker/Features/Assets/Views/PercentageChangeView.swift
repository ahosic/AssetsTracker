//
//  PercentageChangeView.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 08.04.25.
//

import SwiftUI

struct PercentageChangeView: View {
    
    let percentageValue: Decimal
    
    var body: some View {
        Text(percentageValue / 100, format: .percent.sign(strategy: .always()).precision(.fractionLength(2)))
            .font(.caption)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(backgroundColor())
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    
    private func backgroundColor() -> Color {
        if percentageValue > 0 {
            .green
        } else if percentageValue < 0 {
            .red
        } else {
            .yellow
        }
    }
}

#Preview {
    PercentageChangeView(percentageValue: Decimal(string: "3.36")!)
}
