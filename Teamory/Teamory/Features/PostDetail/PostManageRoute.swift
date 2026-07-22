//
//  PostManageRoute.swift
//  Teamory
//

import Foundation

/// 내가 올린 모집글 상세화면에서의 push 내비게이션 라우트.
enum PostManageRoute: Hashable {
    case edit(RecruitmentPost)
    case applicants(RecruitmentPost)
}
