//
//  RecruitmentCoverView.swift
//  Teamory
//

import SwiftUI

/// 표지 이미지가 없는 임시 상태에서 카테고리 태그를 함께 보여주는 그라디언트 커버.
struct RecruitmentCoverView: View {
    let category: RecruitmentCategory
    var height: CGFloat = 140

    var body: some View {
        Theme.Color.coverGradient
            .frame(height: height)
            .overlay(alignment: .bottomLeading) {
                Text(category.rawValue)
                    .font(.scDream(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(Color.black.opacity(0.28)))
                    .padding(16)
            }
    }
}

struct BookmarkButton: View {
    let isBookmarked: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(isBookmarked ? Theme.Color.brand : .black.opacity(0.7))
                .frame(width: 36, height: 36)
                .background(.white, in: Circle())
        }
    }
}
