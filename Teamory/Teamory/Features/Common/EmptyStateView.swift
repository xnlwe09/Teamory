//
//  EmptyStateView.swift
//  Teamory
//

import SwiftUI

struct EmptyStateView: View {
    let message: String

    var body: some View {
        Text(message)
            .font(.scDream(size: 14.5))
            .foregroundStyle(Theme.Color.textTertiary)
    }
}
