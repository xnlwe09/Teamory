//
//  MyPageViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class MyPageViewModel {
    private(set) var profile: UserProfile?
    private(set) var isLoading = false

    func loadProfile() async {
        isLoading = true
        defer { isLoading = false }
        // TODO: Supabase 연동 후 실제 프로필 조회 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(200))
        profile = UserProfile(
            name: "박지원",
            initial: "박",
            role: "iOS Developer",
            school: "한국대학교 컴퓨터공학과 3학년",
            techStack: ["Swift", "UIKit", "SwiftUI", "SnapKit"],
            postCount: 3,
            applicationCount: 5,
            bookmarkCount: 8
        )
    }
}
