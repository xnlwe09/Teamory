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

    let stats: [HomeStat] = [
        HomeStat(emoji: "📋", value: "247", label: "모집 중"),
        HomeStat(emoji: "⏰", value: "38", label: "이번 주 마감"),
        HomeStat(emoji: "🎉", value: "1.2K", label: "합류 성공")
    ]

    func filteredPosts(from posts: [RecruitmentPost]) -> [RecruitmentPost] {
        guard selectedCategory != .all else { return posts }
        return posts.filter { $0.category == selectedCategory }
    }
}
