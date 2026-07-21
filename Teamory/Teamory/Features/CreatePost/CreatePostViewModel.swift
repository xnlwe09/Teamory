//
//  CreatePostViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class CreatePostViewModel {
    var title: String = ""
    var selectedCategory: RecruitmentCategory?
    var selectedPositions: Set<String> = []
    var selectedTechStack: Set<String> = []
    var minMembers: Int = 2
    var maxMembers: Int = 2
    var description: String = ""
    var isSubmitting = false

    let categoryOptions = RecruitmentCategory.allCases.filter { $0 != .all }
    let positionOptions = ["iOS", "Android", "Backend", "Frontend", "AI", "UI/UX Designer", "PM", "QA", "DevOps"]
    let techStackOptions = ["Swift", "UIKit", "SwiftUI", "React", "Vue", "Next.js", "Node.js", "Python", "Spring", "Flutter", "Firebase", "Docker"]
    let memberCountRange = Array(1...20)

    var canPost: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty
            && selectedCategory != nil
            && !selectedPositions.isEmpty
            && !description.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && minMembers <= maxMembers
    }

    func togglePosition(_ position: String) {
        if selectedPositions.contains(position) {
            selectedPositions.remove(position)
        } else {
            selectedPositions.insert(position)
        }
    }

    func toggleTechStack(_ tech: String) {
        if selectedTechStack.contains(tech) {
            selectedTechStack.remove(tech)
        } else {
            selectedTechStack.insert(tech)
        }
    }

    func setMinMembers(_ value: Int) {
        minMembers = value
        if maxMembers < minMembers {
            maxMembers = minMembers
        }
    }

    func setMaxMembers(_ value: Int) {
        maxMembers = value
        if minMembers > maxMembers {
            minMembers = maxMembers
        }
    }

    func post() async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 모집글 등록 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(400))
    }
}
