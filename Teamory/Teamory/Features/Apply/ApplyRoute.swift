//
//  ApplyRoute.swift
//  Teamory
//

import Foundation

/// PostDetail -> Apply push 내비게이션에 쓰이는 값 타입 라우트.
struct ApplyRoute: Hashable {
    let post: RecruitmentPost
    var existingApplication: ApplicationDraft?
}
