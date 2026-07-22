//
//  RecruitmentPost.swift
//  Teamory
//

import Foundation

enum RecruitmentCategory: String, CaseIterable, Identifiable, Hashable {
    case all = "전체"
    case hackathon = "해커톤"
    case contest = "공모전"
    case capstone = "졸업프로젝트"
    case teamProject = "팀프로젝트"
    case study = "스터디"
    case etc = "기타"

    var id: String { rawValue }
}

enum ActivityType: String, CaseIterable, Hashable {
    case offline = "오프라인"
    case online = "온라인"
    case hybrid = "혼합"
}

struct Organizer: Identifiable, Hashable {
    let id: UUID = UUID()
    let name: String
    let role: String
    let initial: String
}

struct RecruitmentPost: Identifiable, Hashable {
    let id: UUID = UUID()
    let category: RecruitmentCategory
    let title: String
    let deadlineInDays: Int
    let organizer: Organizer
    let currentMembers: Int
    let maxMembers: Int
    let region: String
    let activityType: ActivityType
    let description: String
    let positions: [String]
    let techStack: [String]
    var isBookmarked: Bool = false

    var dDayText: String { "D-\(deadlineInDays)" }
}
