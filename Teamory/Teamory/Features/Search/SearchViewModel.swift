//
//  SearchViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class SearchViewModel {
    var searchText: String = ""
    var selectedRole: String = "전체"
    private(set) var allPosts: [RecruitmentPost] = []
    private(set) var isLoading = false

    let roles: [String] = ["전체", "iOS", "Android", "Backend", "Frontend", "Designer"]

    var filteredPosts: [RecruitmentPost] {
        allPosts.filter { post in
            matchesRole(post) && matchesSearchText(post)
        }
    }

    func loadPosts() async {
        isLoading = true
        defer { isLoading = false }
        // TODO: Supabase 연동 후 실제 검색 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(200))
        allPosts = MockPostRepository.posts
    }

    func toggleBookmark(for postID: RecruitmentPost.ID) {
        guard let index = allPosts.firstIndex(where: { $0.id == postID }) else { return }
        allPosts[index].isBookmarked.toggle()
    }

    private func matchesRole(_ post: RecruitmentPost) -> Bool {
        guard selectedRole != "전체" else { return true }
        return post.positions.contains { $0.localizedCaseInsensitiveContains(selectedRole) }
    }

    private func matchesSearchText(_ post: RecruitmentPost) -> Bool {
        guard !searchText.trimmingCharacters(in: .whitespaces).isEmpty else { return true }
        let keyword = searchText
        return post.title.localizedCaseInsensitiveContains(keyword)
            || post.positions.contains { $0.localizedCaseInsensitiveContains(keyword) }
            || post.techStack.contains { $0.localizedCaseInsensitiveContains(keyword) }
    }
}
