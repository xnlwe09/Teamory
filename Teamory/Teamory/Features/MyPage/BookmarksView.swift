//
//  BookmarksView.swift
//  Teamory
//

import SwiftUI

struct BookmarksView: View {
    @Environment(BookmarkStore.self) private var bookmarkStore
    @State private var allPosts: [RecruitmentPost] = []

    private var bookmarkedPosts: [RecruitmentPost] {
        allPosts.filter { bookmarkStore.isBookmarked($0.id) }
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(bookmarkedPosts) { post in
                    NavigationLink(value: post) {
                        RecruitmentPostCard(post: post, isBookmarked: true) {
                            bookmarkStore.toggle(post.id)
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
        .task {
            allPosts = MockPostRepository.posts
        }
    }
}

#Preview {
    NavigationStack {
        BookmarksView()
    }
    .environment(BookmarkStore())
}
