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
    let id: UUID
    let name: String
    let role: String
    let initial: String

    init(id: UUID = UUID(), name: String, role: String, initial: String) {
        self.id = id
        self.name = name
        self.role = role
        self.initial = initial
    }
}

struct RecruitmentPost: Identifiable, Hashable {
    let id: UUID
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

    init(
        id: UUID = UUID(),
        category: RecruitmentCategory,
        title: String,
        deadlineInDays: Int,
        organizer: Organizer,
        currentMembers: Int,
        maxMembers: Int,
        region: String,
        activityType: ActivityType,
        description: String,
        positions: [String],
        techStack: [String]
    ) {
        self.id = id
        self.category = category
        self.title = title
        self.deadlineInDays = deadlineInDays
        self.organizer = organizer
        self.currentMembers = currentMembers
        self.maxMembers = maxMembers
        self.region = region
        self.activityType = activityType
        self.description = description
        self.positions = positions
        self.techStack = techStack
    }

    var dDayText: String { "D-\(deadlineInDays)" }
}
