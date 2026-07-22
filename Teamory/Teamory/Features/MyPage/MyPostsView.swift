//
//  MyPostsView.swift
//  Teamory
//

import SwiftUI

/// 내가 작성한 모집글 목록. 실제 작성자 구분 데이터가 없어 임시로 전체 게시글을 보여준다.
struct MyPostsView: View {
    @Environment(PostStore.self) private var postStore

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(postStore.posts) { post in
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
            if postStore.posts.isEmpty {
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
}
