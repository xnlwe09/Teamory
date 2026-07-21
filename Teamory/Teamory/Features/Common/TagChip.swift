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

/// 사용자가 직접 입력해 추가한 칩. 항상 선택 상태로 표시되며 x 버튼으로 제거한다.
struct RemovableChip: View {
    let text: String
    let onRemove: () -> Void

    var body: some View {
        HStack(spacing: 6) {
            Text(text)
                .font(.scDream(size: 14, weight: .medium))
                .foregroundStyle(.white)

            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.white)
            }
        }
        .padding(.leading, 16)
        .padding(.trailing, 12)
        .padding(.vertical, 9)
        .background(Capsule().fill(Theme.Color.brand))
    }
}

/// 포지션, 기술 스택처럼 목록에 없는 값을 직접 입력해 추가할 때 쓰는 "+" 버튼.
struct AddChipButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "plus")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Theme.Color.textSecondary)
                .frame(width: 38, height: 38)
                .overlay(
                    Circle()
                        .stroke(Color.black.opacity(0.15), lineWidth: 1)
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
