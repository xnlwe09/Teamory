//
//  CustomTabBar.swift
//  Teamory
//

import SwiftUI

struct CustomTabBar: View {
    @Binding var selection: TabItem
    var showChatBadge: Bool = false
    var bottomInset: CGFloat = 0
    let onTapRecruit: () -> Void

    private let leadingItems: [TabItem] = [.home, .search]
    private let trailingItems: [TabItem] = [.chat, .my]

    var body: some View {
        ZStack(alignment: .top) {
            HStack(spacing: 0) {
                ForEach(leadingItems, id: \.self) { item in
                    tabButton(item)
                }

                Spacer()
                    .frame(width: 64)

                ForEach(trailingItems, id: \.self) { item in
                    tabButton(item)
                }
            }
            .padding(.horizontal, 12)
            .padding(.top, 10)
            .padding(.bottom, 6)

            recruitButton
                .offset(y: -22)
        }
        .padding(.bottom, bottomInset)
        .frame(maxWidth: .infinity)
        .background(
            Theme.Color.surface
                .clipShape(UnevenRoundedRectangle(topLeadingRadius: 24, topTrailingRadius: 24))
                .shadow(color: .black.opacity(0.06), radius: 12, y: -4)
        )
    }

    private func tabButton(_ item: TabItem) -> some View {
        Button {
            selection = item
        } label: {
            VStack(spacing: 4) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: item.symbolName)
                        .font(.system(size: 21, weight: .medium))

                    if item == .chat, showChatBadge {
                        Circle()
                            .fill(.red)
                            .frame(width: 6, height: 6)
                            .offset(x: 5, y: -2)
                    }
                }
                .frame(height: 22)

                Text(item.title)
                    .font(.scDream(size: 11, weight: .medium))
            }
            .foregroundStyle(selection == item ? Theme.Color.brand : Theme.Color.textTertiary)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private var recruitButton: some View {
        Button(action: onTapRecruit) {
            VStack(spacing: 4) {
                Image(systemName: "plus")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 56)
                    .background(Theme.Color.brand, in: Circle())
                    .shadow(color: Theme.Color.brand.opacity(0.35), radius: 10, y: 4)

                Text("모집")
                    .font(.scDream(size: 11, weight: .medium))
                    .foregroundStyle(Theme.Color.textSecondary)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    CustomTabBar(selection: .constant(.home), showChatBadge: true) {}
}
