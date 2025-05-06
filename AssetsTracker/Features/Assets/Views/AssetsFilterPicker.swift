//
//  AssetsFilterPicker.swift
//  AssetsTracker
//
//  Created by Almin Hosic on 07.04.25.
//

import SwiftUI

struct AssetsFilterPicker: View {
    
    @Binding
    var selectedFilter: FilterStrategyType
    
    var body: some View {
        HStack {
            ForEach(FilterStrategyType.allCases) { filter in
                Button {
                    self.selectedFilter = filter
                } label: {
                    Text(filter.rawValue)
                        .fontWeight(.medium)
                        .padding(4)
                }
                .foregroundColor(self.selectedFilter == filter ? .white : .black)
                .tint(self.selectedFilter == filter ? .black : .clear)
                .buttonStyle(.borderedProminent)
                .buttonBorderShape(.capsule)
                .controlSize(.small)
            }
        }
    }
}
