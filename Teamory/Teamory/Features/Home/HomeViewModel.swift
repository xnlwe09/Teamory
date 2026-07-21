//
//  HomeViewModel.swift
//  Teamory
//

import Foundation
import Observation

struct HomeStat: Identifiable {
    let id = UUID()
    let emoji: String
    let value: String
    let label: String
}

@Observable
final class HomeViewModel {
    var userName: String = "신주희"
    var selectedCategory: RecruitmentCategory = .all
    private(set) var allPosts: [RecruitmentPost] = []
    private(set) var isLoading = false

    let stats: [HomeStat] = [
        HomeStat(emoji: "📋", value: "247", label: "모집 중"),
        HomeStat(emoji: "⏰", value: "38", label: "이번 주 마감"),
        HomeStat(emoji: "🎉", value: "1.2K", label: "합류 성공")
    ]

    var filteredPosts: [RecruitmentPost] {
        guard selectedCategory != .all else { return allPosts }
        return allPosts.filter { $0.category == selectedCategory }
    }
    
    func loadPosts() async {
        isLoading = true
        defer { isLoading = false }
        // TODO: Supabase 연동 후 실제 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(200))
        allPosts = MockPostRepository.posts
    }

    func toggleBookmark(for postID: RecruitmentPost.ID) {
        guard let index = allPosts.firstIndex(where: { $0.id == postID }) else { return }
        allPosts[index].isBookmarked.toggle()
    }
}
