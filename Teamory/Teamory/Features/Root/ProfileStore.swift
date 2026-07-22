//
//  ProfileStore.swift
//  Teamory
//

import Foundation
import Observation

/// 내 프로필 정보를 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class ProfileStore {
    var profile = UserProfile(
        name: "박지원",
        school: "한국대학교 컴퓨터공학과 3학년",
        roles: ["iOS"],
        techStack: ["Swift", "UIKit", "SwiftUI", "SnapKit"],
        bio: "",
        githubURL: "",
        portfolioURL: "",
        age: nil,
        postCount: 3,
        applicationCount: 0,
        bookmarkCount: 0
    )
}
