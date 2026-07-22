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

    let roles: [String] = ["전체", "iOS", "Android", "Backend", "Frontend", "Designer"]

    func filteredPosts(from posts: [RecruitmentPost]) -> [RecruitmentPost] {
        posts.filter { post in
            matchesRole(post) && matchesSearchText(post)
        }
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
