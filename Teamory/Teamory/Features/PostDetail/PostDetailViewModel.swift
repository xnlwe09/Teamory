//
//  PostDetailViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class PostDetailViewModel {
    var post: RecruitmentPost
    var hasApplied: Bool = false
    var application: ApplicationDraft?
    var showCancelConfirmation: Bool = false
    var isSubmitting: Bool = false

    init(post: RecruitmentPost) {
        self.post = post
    }

    func toggleBookmark() {
        post.isBookmarked.toggle()
    }

    func cancelButtonTapped() {
        showCancelConfirmation = true
    }

    func didSubmitApplication(_ draft: ApplicationDraft) {
        application = draft
        hasApplied = true
    }

    func confirmCancelApplication() {
        Task { await cancelApplication() }
    }

    private func cancelApplication() async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 지원 취소 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(300))
        hasApplied = false
        application = nil
    }
}
