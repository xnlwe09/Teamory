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

    var minAge: Int?
    var maxAge: Int?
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
    let positionOptions = PositionCatalog.options
    let techStackOptions = TechStackCatalog.options
    let dropdownMemberRange = Array(1...8)

    private let editingPostID: RecruitmentPost.ID?
    private let originalOrganizer: Organizer?
    private let originalCurrentMembers: Int?

    var isEditing: Bool { editingPostID != nil }

    init() {
        editingPostID = nil
        originalOrganizer = nil
        originalCurrentMembers = nil
    }

    init(editing post: RecruitmentPost) {
        editingPostID = post.id
        originalOrganizer = post.organizer
        originalCurrentMembers = post.currentMembers

        title = post.title
        selectedCategory = post.category
        minMembers = post.currentMembers
        maxMembers = post.maxMembers
        description = post.description
        deadlineDate = Calendar.current.date(byAdding: .day, value: post.deadlineInDays, to: Date()) ?? Date()
        activityType = post.activityType
        region = post.region

        selectedPositions = Set(post.positions.filter { PositionCatalog.options.contains($0) })
        customPositions = post.positions.filter { !PositionCatalog.options.contains($0) }

        selectedTechStack = Set(post.techStack.filter { TechStackCatalog.options.contains($0) })
        customTechStack = post.techStack.filter { !TechStackCatalog.options.contains($0) }
    }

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

    func buildPost() -> RecruitmentPost {
        let today = Calendar.current.startOfDay(for: Date())
        let targetDay = Calendar.current.startOfDay(for: deadlineDate)
        let deadlineInDays = max(0, Calendar.current.dateComponents([.day], from: today, to: targetDay).day ?? 0)

        let positions = positionOptions.filter { selectedPositions.contains($0) } + customPositions
        let techStack = techStackOptions.filter { selectedTechStack.contains($0) } + customTechStack

        return RecruitmentPost(
            id: editingPostID ?? UUID(),
            category: selectedCategory ?? .etc,
            title: title.trimmingCharacters(in: .whitespaces),
            deadlineInDays: deadlineInDays,
            organizer: originalOrganizer ?? Organizer(name: "나", role: positions.first ?? "", initial: "나"),
            currentMembers: originalCurrentMembers ?? minMembers,
            maxMembers: maxMembers,
            region: region,
            activityType: activityType,
            description: description.trimmingCharacters(in: .whitespacesAndNewlines),
            positions: positions,
            techStack: techStack
        )
    }

    func post() async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 모집글 등록 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(400))
    }
}
