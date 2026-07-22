//
//  MyPostsView.swift
//  Teamory
//

import SwiftUI

/// 내가 작성한 모집글 목록. 실제 작성자 구분 데이터가 없어 임시로 전체 목업 게시글을 보여준다.
struct MyPostsView: View {
    @Environment(BookmarkStore.self) private var bookmarkStore
    @State private var posts: [RecruitmentPost] = []

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(posts) { post in
                    NavigationLink(value: post) {
                        RecruitmentPostCard(post: post, isBookmarked: bookmarkStore.isBookmarked(post.id)) {
                            bookmarkStore.toggle(post.id)
                        }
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
            PostDetailView(post: post)
        }
        .overlay {
            if posts.isEmpty {
                EmptyStateView(message: "작성한 모집글이 없어요")
            }
        }
        .task {
            // TODO: Supabase 연동 후 로그인한 사용자가 작성한 모집글만 조회하도록 교체
            posts = MockPostRepository.posts
        }
    }
}

#Preview {
    NavigationStack {
        MyPostsView()
    }
    .environment(BookmarkStore())
}
