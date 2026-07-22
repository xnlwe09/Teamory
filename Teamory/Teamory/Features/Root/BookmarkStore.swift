//
//  BookmarkStore.swift
//  Teamory
//

import Foundation
import Observation

/// 북마크 상태를 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class BookmarkStore {
    private(set) var bookmarkedIDs: Set<RecruitmentPost.ID> = []

    func isBookmarked(_ postID: RecruitmentPost.ID) -> Bool {
        bookmarkedIDs.contains(postID)
    }

    func toggle(_ postID: RecruitmentPost.ID) {
        if bookmarkedIDs.contains(postID) {
            bookmarkedIDs.remove(postID)
        } else {
            bookmarkedIDs.insert(postID)
        }
    }
}
