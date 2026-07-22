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
    var applicantName: String
    var draft: ApplicationDraft
    var status: ApplicationStatus = .pending
}

/// 지원 내역을 화면 간에 공유하기 위한 전역 저장소.
/// "지원 현황"(내가 지원한 글)과 "지원 확인하기"(내 글에 들어온 지원)를 함께 담아 관리한다.
@Observable
final class ApplicationStore {
    // TODO: Supabase 연동 후 UI 확인용 목업 데이터 제거
    private(set) var applications: [SubmittedApplication] = ApplicationStore.mockApplications()

    func application(for postID: RecruitmentPost.ID) -> SubmittedApplication? {
        applications.first { $0.post.id == postID }
    }

    func applications(for postID: RecruitmentPost.ID) -> [SubmittedApplication] {
        applications.filter { $0.post.id == postID }
    }

    func isApplied(to postID: RecruitmentPost.ID) -> Bool {
        application(for: postID) != nil
    }

    func submit(post: RecruitmentPost, draft: ApplicationDraft) {
        if let index = applications.firstIndex(where: { $0.post.id == post.id }) {
            applications[index].draft = draft
        } else {
            applications.append(SubmittedApplication(post: post, applicantName: "박지원", draft: draft))
        }
    }

    func cancel(postID: RecruitmentPost.ID) {
        applications.removeAll { $0.post.id == postID }
    }

    func updateStatus(_ applicationID: SubmittedApplication.ID, to status: ApplicationStatus) {
        guard let index = applications.firstIndex(where: { $0.id == applicationID }) else { return }
        applications[index].status = status
    }

    private static func mockApplications() -> [SubmittedApplication] {
        let posts = MockPostRepository.posts
        let applicantNames = ["김민준", "이서연", "박도윤", "최지우"]

        var result = posts.enumerated().map { index, post in
            SubmittedApplication(
                post: post,
                applicantName: applicantNames[index % applicantNames.count],
                draft: ApplicationDraft(
                    selectedPositions: Set(post.positions.prefix(1)),
                    selectedTechStack: Set(post.techStack.prefix(2)),
                    introduction: "함께 열심히 해보고 싶습니다. 잘 부탁드립니다.",
                    portfolioURL: ""
                ),
                status: [ApplicationStatus.pending, .accepted, .rejected][index % 3]
            )
        }

        // 지원 확인하기 화면을 미리 볼 수 있도록 첫 번째 글에 지원자를 더 추가한다.
        if let firstPost = posts.first {
            result.append(
                SubmittedApplication(
                    post: firstPost,
                    applicantName: "이서연",
                    draft: ApplicationDraft(
                        selectedPositions: Set(firstPost.positions.suffix(1)),
                        selectedTechStack: Set(firstPost.techStack.prefix(2)),
                        introduction: "디자인과 프론트엔드 경험이 있습니다.",
                        portfolioURL: "https://github.com/example"
                    ),
                    status: .pending
                )
            )
            result.append(
                SubmittedApplication(
                    post: firstPost,
                    applicantName: "최지우",
                    draft: ApplicationDraft(
                        selectedPositions: Set(firstPost.positions.prefix(1)),
                        selectedTechStack: Set(firstPost.techStack.prefix(1)),
                        introduction: "관련 프로젝트 경험이 많습니다.",
                        portfolioURL: ""
                    ),
                    status: .accepted
                )
            )
        }

        return result
    }
}
