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

/// 지원 포지션, 기술 스택처럼 사용자가 직접 골라 선택/해제하는 칩.
struct SelectableChip: View {
    let text: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.scDream(size: 14, weight: .medium))
                .foregroundStyle(isSelected ? .white : Theme.Color.textSecondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 9)
                .background(
                    Capsule()
                        .fill(isSelected ? Theme.Color.brand : Theme.Color.surface)
                )
                .overlay(
                    Capsule()
                        .stroke(isSelected ? .clear : Color.black.opacity(0.15), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}

struct CategoryFilterChip: View {
    let title: String
    let isSelected: Bool

    var body: some View {
        Text(title)
            .font(.scDream(size: 14, weight: .medium))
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
