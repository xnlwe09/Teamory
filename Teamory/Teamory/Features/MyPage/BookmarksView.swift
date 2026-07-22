//
//  BookmarksView.swift
//  Teamory
//

import SwiftUI

struct BookmarksView: View {
    @Environment(BookmarkStore.self) private var bookmarkStore
    @Environment(PostStore.self) private var postStore

    private var bookmarkedPosts: [RecruitmentPost] {
        postStore.posts.filter { bookmarkStore.isBookmarked($0.id) }
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(bookmarkedPosts) { post in
                    NavigationLink(value: post) {
                        RecruitmentPostCard(post: post, isBookmarked: true) {
                            Task { await bookmarkStore.toggle(post.id) }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle("북마크")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: RecruitmentPost.self) { post in
            PostDetailView(post: post)
        }
        .overlay {
            if bookmarkedPosts.isEmpty {
                EmptyStateView(message: "북마크한 모집글이 없어요")
            }
        }
    }
}

#Preview {
    NavigationStack {
        BookmarksView()
    }
    .environment(BookmarkStore())
    .environment(PostStore())
}
