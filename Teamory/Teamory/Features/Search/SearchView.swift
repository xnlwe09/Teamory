//
//  SearchView.swift
//  Teamory
//

import SwiftUI

struct SearchView: View {
    @State private var viewModel = SearchViewModel()
    @Environment(\.tabBarBottomInset) private var tabBarBottomInset
    @Environment(BookmarkStore.self) private var bookmarkStore
    @Environment(PostStore.self) private var postStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                searchField
                roleFilter
                resultSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 16)
            .padding(.bottom, 24)
        }
        .background(Theme.Color.surface)
        .navigationTitle("검색")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom, spacing: 0) {
            Color.clear.frame(height: tabBarBottomInset)
        }
        .navigationDestination(for: RecruitmentPost.self) { post in
            PostDetailView(post: post)
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(Theme.Color.textTertiary)
            TextField("포지션, 기술스택 검색", text: $viewModel.searchText)
                .font(.scDream(size: 15))
                .autocorrectionDisabled()
                .textInputAutocapitalization(.never)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
    }

    private var roleFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(viewModel.roles, id: \.self) { role in
                    Button {
                        viewModel.selectedRole = role
                    } label: {
                        CategoryFilterChip(title: role, isSelected: viewModel.selectedRole == role)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .scrollClipDisabled()
    }

    private var resultSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 4) {
                Text("검색 결과")
                    .font(.scDream(size: 14, weight: .medium))
                    .foregroundStyle(Theme.Color.textSecondary)
                Text("\(viewModel.filteredPosts(from: postStore.posts).count)개")
                    .font(.scDream(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.Color.brand)
            }

            LazyVStack(spacing: 16) {
                ForEach(viewModel.filteredPosts(from: postStore.posts)) { post in
                    NavigationLink(value: post) {
                        RecruitmentPostCard(post: post, isBookmarked: bookmarkStore.isBookmarked(post.id)) {
                            Task { await bookmarkStore.toggle(post.id) }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        SearchView()
    }
    .environment(BookmarkStore())
    .environment(PostStore())
}
