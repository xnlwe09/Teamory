//
//  ApplyViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class ApplyViewModel {
    let post: RecruitmentPost
    var selectedPositions: Set<String> = []
    var selectedTechStack: Set<String> = []
    var introduction: String = ""
    var portfolioURL: String = ""
    var isSubmitting = false

    let introductionLimit = 500

    init(post: RecruitmentPost) {
        self.post = post
    }

    var canSubmit: Bool {
        !selectedPositions.isEmpty && !introduction.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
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

    func clampIntroductionIfNeeded() {
        if introduction.count > introductionLimit {
            introduction = String(introduction.prefix(introductionLimit))
        }
    }

    func submit() async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 지원서 제출 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(400))
    }
}
