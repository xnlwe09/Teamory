//
//  RecruitmentPostCard.swift
//  Teamory
//

import SwiftUI

struct RecruitmentPostCard: View {
    let post: RecruitmentPost
    var showBookmark: Bool = true
    var isBookmarked: Bool = false
    var onToggleBookmark: () -> Void = {}

    private let maxVisibleStack = 3

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            RecruitmentCoverView(category: post.category)
                .overlay(alignment: .topTrailing) {
                    if showBookmark {
                        BookmarkButton(isBookmarked: isBookmarked, action: onToggleBookmark)
                            .padding(12)
                    }
                }

            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top) {
                    Text(post.title)
                        .font(.scDream(size: 17, weight: .semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    Spacer(minLength: 8)

                    Text(post.dDayText)
                        .font(.scDream(size: 13, weight: .medium))
                        .foregroundStyle(Theme.Color.brand)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(Theme.Color.brand.opacity(0.1)))
                }

                FlowTags(tags: post.positions, style: .blue)
                FlowTags(tags: overflowedStack, style: .gray)

                Divider()

                HStack(spacing: 14) {
                    Label(post.region, systemImage: "mappin.circle")
                    Label(post.activityType.rawValue, systemImage: "rectangle.on.rectangle")
                }
                .font(.scDream(size: 12.5))
                .foregroundStyle(Theme.Color.textTertiary)
            }
            .padding(16)
        }
        .background(Theme.Color.surface, in: RoundedRectangle(cornerRadius: Theme.Radius.card))
        .clipShape(RoundedRectangle(cornerRadius: Theme.Radius.card))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.card)
                .stroke(Color.black.opacity(0.06), lineWidth: 1)
        )
    }

    private var overflowedStack: [String] {
        guard post.techStack.count > maxVisibleStack else { return post.techStack }
        let visible = Array(post.techStack.prefix(maxVisibleStack))
        return visible + ["+\(post.techStack.count - maxVisibleStack)"]
    }
}

/// 태그가 많아지면 자동 줄바꿈되는 가로 태그 목록.
struct FlowTags: View {
    let tags: [String]
    let style: TagChip.Style

    var body: some View {
        FlowLayout(spacing: 8) {
            ForEach(tags, id: \.self) { tag in
                TagChip(text: tag, style: style)
            }
        }
    }
}

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        var origin = CGPoint.zero
        var rowHeight: CGFloat = 0
        var maxWidth: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if origin.x + size.width > width, origin.x > 0 {
                origin.x = 0
                origin.y += rowHeight + spacing
                rowHeight = 0
            }
            origin.x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
            maxWidth = max(maxWidth, origin.x - spacing)
        }

        return CGSize(width: maxWidth, height: origin.y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var origin = CGPoint(x: bounds.minX, y: bounds.minY)
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if origin.x + size.width > bounds.maxX, origin.x > bounds.minX {
                origin.x = bounds.minX
                origin.y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: origin, proposal: ProposedViewSize(size))
            origin.x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}
