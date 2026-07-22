//
//  MyPostsView.swift
//  Teamory
//

import SwiftUI

/// 내가 작성한 모집글 목록.
struct MyPostsView: View {
    @Environment(PostStore.self) private var postStore
    @Environment(AppSession.self) private var session

    private var myPosts: [RecruitmentPost] {
        postStore.posts.filter { $0.organizer.id == session.userID }
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(myPosts) { post in
                    NavigationLink(value: post) {
                        RecruitmentPostCard(post: post, showBookmark: false)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle("내 모집글")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: RecruitmentPost.self) { post in
            PostDetailView(post: post, isOwnedByMe: true)
        }
        .overlay {
            if myPosts.isEmpty {
                EmptyStateView(message: "작성한 모집글이 없어요")
            }
        }
    }
}

#Preview {
    NavigationStack {
        MyPostsView()
    }
    .environment(PostStore())
    .environment(BookmarkStore())
    .environment(ApplicationStore())
    .environment(AppSession())
}
