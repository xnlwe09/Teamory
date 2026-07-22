//
//  PostDetailViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class PostDetailViewModel {
    let post: RecruitmentPost
    var showCancelConfirmation: Bool = false
    var showCloseConfirmation: Bool = false
    var isSubmitting: Bool = false
    var isClosed: Bool = false

    init(post: RecruitmentPost) {
        self.post = post
    }

    func cancelButtonTapped() {
        showCancelConfirmation = true
    }

    func confirmCancelApplication(applicationStore: ApplicationStore) {
        Task { await cancelApplication(applicationStore: applicationStore) }
    }

    private func cancelApplication(applicationStore: ApplicationStore) async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 지원 취소 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(300))
        applicationStore.cancel(postID: post.id)
    }

    func closeButtonTapped() {
        showCloseConfirmation = true
    }

    func confirmCloseRecruitment() {
        Task { await closeRecruitment() }
    }

    private func closeRecruitment() async {
        isSubmitting = true
        defer { isSubmitting = false }
        // TODO: Supabase 연동 후 실제 모집 마감 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(300))
        isClosed = true
    }
}
