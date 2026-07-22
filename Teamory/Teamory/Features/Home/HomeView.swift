//
//  HomeView.swift
//  Teamory
//

import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @Environment(\.tabBarBottomInset) private var tabBarBottomInset
    @Environment(BookmarkStore.self) private var bookmarkStore
    @Environment(PostStore.self) private var postStore
    @Environment(ProfileStore.self) private var profileStore

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                greeting

                HStack(spacing: 10) {
                    ForEach(viewModel.stats) { stat in
                        StatCardView(stat: stat)
                    }
                }

                categoryFilter

                postSection
            }
            .padding(.horizontal, 20)
            .padding(.top, 20)
            .padding(.bottom, 24)
        }
        .background(Theme.Color.surface)
        .safeAreaInset(edge: .top, spacing: 0) {
            logoBar
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            Color.clear.frame(height: tabBarBottomInset)
        }
        .navigationDestination(for: RecruitmentPost.self) { post in
            PostDetailView(post: post)
        }
        .task {
            await profileStore.load()
            await postStore.load()
            await bookmarkStore.load()
        }
    }

    private var logoBar: some View {
        HStack {
            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(height: 22)
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(Theme.Color.surface)
    }

    private var greeting: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("안녕하세요, \(profileStore.profile.name)님 👋")
                .font(.scDream(size: 15))
                .foregroundStyle(Theme.Color.textTertiary)
            Text("지금 팀원을 찾고\n계신가요?")
                .font(.scDream(size: 26, weight: .semibold))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(RecruitmentCategory.allCases) { category in
                    Button {
                        viewModel.selectedCategory = category
                    } label: {
                        CategoryFilterChip(title: category.rawValue, isSelected: viewModel.selectedCategory == category)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .scrollClipDisabled()
    }

    private var postSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("모집 중인 팀")
                    .font(.scDream(size: 18, weight: .semibold))
                Spacer()
                Text("\(viewModel.filteredPosts(from: postStore.posts).count)개")
                    .font(.scDream(size: 14, weight: .medium))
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
        HomeView()
    }
    .environment(BookmarkStore())
    .environment(PostStore())
    .environment(ProfileStore())
}
