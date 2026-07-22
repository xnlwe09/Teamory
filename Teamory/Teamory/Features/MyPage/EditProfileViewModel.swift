//
//  EditProfileViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class EditProfileViewModel {
    var name: String
    var age: Int?
    var selectedRoles: Set<String>
    var customRoles: [String]
    var selectedTechStack: Set<String>
    var customTechStack: [String]
    var bio: String
    var githubURL: String
    var portfolioURL: String

    var newRoleText: String = ""
    var newTechStackText: String = ""
    var isAddingRole = false
    var isAddingTechStack = false
    var isSubmitting = false
    var showAvatarNotice = false

    let roleOptions = PositionCatalog.options
    let techStackOptions = TechStackCatalog.options
    let ageOptions = Array(14...60)

    init(profile: UserProfile) {
        name = profile.name
        age = profile.age
        bio = profile.bio
        githubURL = profile.githubURL
        portfolioURL = profile.portfolioURL

        selectedRoles = Set(profile.roles.filter { PositionCatalog.options.contains($0) })
        customRoles = profile.roles.filter { !PositionCatalog.options.contains($0) }

        selectedTechStack = Set(profile.techStack.filter { TechStackCatalog.options.contains($0) })
        customTechStack = profile.techStack.filter { !TechStackCatalog.options.contains($0) }
    }

    var canSave: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func toggleRole(_ role: String) {
        if selectedRoles.contains(role) {
            selectedRoles.remove(role)
        } else {
            selectedRoles.insert(role)
        }
    }

    func toggleTechStack(_ tech: String) {
        if selectedTechStack.contains(tech) {
            selectedTechStack.remove(tech)
        } else {
            selectedTechStack.insert(tech)
        }
    }

    func addCustomRole() {
        let trimmed = newRoleText.trimmingCharacters(in: .whitespaces)
        newRoleText = ""
        guard !trimmed.isEmpty, !roleOptions.contains(trimmed), !customRoles.contains(trimmed) else { return }
        customRoles.append(trimmed)
        selectedRoles.insert(trimmed)
    }

    func removeCustomRole(_ role: String) {
        customRoles.removeAll { $0 == role }
        selectedRoles.remove(role)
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

    func apply(to profile: inout UserProfile) {
        profile.name = name.trimmingCharacters(in: .whitespaces)
        profile.age = age
        profile.bio = bio
        profile.githubURL = githubURL
        profile.portfolioURL = portfolioURL
        profile.roles = roleOptions.filter { selectedRoles.contains($0) } + customRoles
        profile.techStack = techStackOptions.filter { selectedTechStack.contains($0) } + customTechStack
    }

    func save() async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 프로필 저장 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(300))
    }
}
