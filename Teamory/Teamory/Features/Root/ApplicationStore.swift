//
//  ApplicationStore.swift
//  Teamory
//

import Foundation
import Observation

enum ApplicationStatus: String {
    case pending = "심사중"
    case accepted = "합격"
    case rejected = "불합격"
}

struct SubmittedApplication: Identifiable {
    let id = UUID()
    let post: RecruitmentPost
    var draft: ApplicationDraft
    var status: ApplicationStatus = .pending
}

/// 지원 내역을 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class ApplicationStore {
    private(set) var applications: [SubmittedApplication] = []

    func application(for postID: RecruitmentPost.ID) -> SubmittedApplication? {
        applications.first { $0.post.id == postID }
    }

    func isApplied(to postID: RecruitmentPost.ID) -> Bool {
        application(for: postID) != nil
    }

    func submit(post: RecruitmentPost, draft: ApplicationDraft) {
        if let index = applications.firstIndex(where: { $0.post.id == post.id }) {
            applications[index].draft = draft
        } else {
            applications.append(SubmittedApplication(post: post, draft: draft))
        }
    }

    func cancel(postID: RecruitmentPost.ID) {
        applications.removeAll { $0.post.id == postID }
    }
}
