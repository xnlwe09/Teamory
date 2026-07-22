//
//  CreatePostViewModel.swift
//  Teamory
//

import Foundation
import Observation

enum AgeRangeMode: String, CaseIterable, Identifiable {
    case minOnly = "이상"
    case maxOnly = "이하"
    case noLimit = "제한없음"

    var id: String { rawValue }
}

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

    var ageRangeMode: AgeRangeMode = .noLimit
    var ageValue: Int = 20
    var deadlineDate: Date = Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date()
    var activityType: ActivityType = .offline
    var region: String = ""

    let ageOptions = Array(14...60)

    var customPositions: [String] = []
    var customTechStack: [String] = []
    var newPositionText: String = ""
    var newTechStackText: String = ""
    var isAddingPosition = false
    var isAddingTechStack = false

    let categoryOptions = RecruitmentCategory.allCases.filter { $0 != .all }
    let positionOptions = ["iOS", "Android", "Frontend", "Backend", "Full-Stack", "AI/ML", "Data", "UI/UX Designer", "PM", "QA", "DevOps"]
    let techStackOptions = ["Swift", "Kotlin", "Java", "JavaScript", "TypeScript", "React", "Vue.js", "Next.js", "Node.js", "Python", "Django", "Spring", "Flutter", "Firebase", "AWS", "Docker", "MySQL", "Figma"]
    let dropdownMemberRange = Array(1...8)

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

    func addCustomPosition() {
        let trimmed = newPositionText.trimmingCharacters(in: .whitespaces)
        newPositionText = ""
        guard !trimmed.isEmpty, !positionOptions.contains(trimmed), !customPositions.contains(trimmed) else { return }
        customPositions.append(trimmed)
        selectedPositions.insert(trimmed)
    }

    func removeCustomPosition(_ position: String) {
        customPositions.removeAll { $0 == position }
        selectedPositions.remove(position)
    }

    func addCustomTechStack() {
        let trimmed = newTechStackText.trimmingCharacters(in: .whitespaces)
        newTechStackText = ""
        guard !trimmed.isEmpty, !techStackOptions.contains(trimmed), !customTechStack.contains(trimmed) else { return }
        customTechStack.append(trimmed)
        selectedTechStack.insert(trimmed)
    }

    func removeCustomTechStack(_ tech: String) {
        customTechStack.removeAll { $0 == tech }
        selectedTechStack.remove(tech)
    }

    func setMinMembers(_ value: Int) {
        minMembers = max(1, value)
        if maxMembers < minMembers {
            maxMembers = minMembers
        }
    }

    func setMaxMembers(_ value: Int) {
        maxMembers = max(1, value)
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
