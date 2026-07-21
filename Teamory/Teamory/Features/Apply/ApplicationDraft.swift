//
//  ApplicationDraft.swift
//  Teamory
//

import Foundation

/// 제출된 지원서 내용. 지원서 수정 시 ApplyView를 채우는 데 사용한다.
struct ApplicationDraft: Hashable {
    var selectedPositions: Set<String>
    var selectedTechStack: Set<String>
    var introduction: String
    var portfolioURL: String
}
