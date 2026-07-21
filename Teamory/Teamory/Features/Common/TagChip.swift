//
//  TagChip.swift
//  Teamory
//

import SwiftUI

struct TagChip: View {
    enum Style {
        case blue
        case gray
    }

    let text: String
    var style: Style = .blue

    var body: some View {
        Text(text)
            .font(.scDream(size: 13, weight: .medium))
            .foregroundStyle(style == .blue ? Theme.Color.brand : Theme.Color.textSecondary)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(style == .blue ? Theme.Color.brand.opacity(0.1) : Theme.Color.background)
            )
    }
}

struct CategoryFilterChip: View {
    let title: String
    let isSelected: Bool

    var body: some View {
        Text(title)
            .font(.scDream(size: 14, weight: .semibold))
            .foregroundStyle(isSelected ? .white : Theme.Color.textSecondary)
            .padding(.horizontal, 16)
            .padding(.vertical, 9)
            .background(
                Capsule()
                    .fill(isSelected ? Theme.Color.brand : Theme.Color.surface)
            )
            .overlay(
                Capsule()
                    .stroke(isSelected ? .clear : Color.black.opacity(0.08), lineWidth: 1)
            )
    }
}
