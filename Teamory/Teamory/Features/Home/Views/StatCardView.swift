//
//  StatCardView.swift
//  Teamory
//

import SwiftUI

struct StatCardView: View {
    let stat: HomeStat

    var body: some View {
        VStack(spacing: 8) {
            Text(stat.emoji)
                .font(.scDream(size: 20))
            Text(stat.value)
                .font(.scDream(size: 19, weight: .semibold))
                .foregroundStyle(.primary)
            Text(stat.label)
                .font(.scDream(size: 12.5))
                .foregroundStyle(Theme.Color.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
    }
}
