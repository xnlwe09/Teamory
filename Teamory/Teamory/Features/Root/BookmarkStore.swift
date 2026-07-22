//
//  BookmarkStore.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import Supabase

/// 북마크 상태를 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class BookmarkStore {
    private(set) var bookmarkedIDs: Set<RecruitmentPost.ID> = []

    func isBookmarked(_ postID: RecruitmentPost.ID) -> Bool {
        bookmarkedIDs.contains(postID)
    }

    func load() async {
        guard let userID = try? await SupabaseManager.client.auth.session.user.id else { return }
        do {
            let rows: [BookmarkRow] = try await SupabaseManager.client
                .from("bookmarks")
                .select("post_id")
                .eq("user_id", value: userID)
                .execute()
                .value
            bookmarkedIDs = Set(rows.map(\.postID))
        } catch {
            print("❌ 북마크 조회 실패:", error)
        }
    }

    func toggle(_ postID: RecruitmentPost.ID) async {
        guard let userID = try? await SupabaseManager.client.auth.session.user.id else { return }

        if bookmarkedIDs.contains(postID) {
            bookmarkedIDs.remove(postID)
            do {
                try await SupabaseManager.client
                    .from("bookmarks")
                    .delete()
                    .eq("user_id", value: userID)
                    .eq("post_id", value: postID)
                    .execute()
            } catch {
                print("❌ 북마크 삭제 실패:", error)
                bookmarkedIDs.insert(postID)
            }
        } else {
            bookmarkedIDs.insert(postID)
            do {
                try await SupabaseManager.client
                    .from("bookmarks")
                    .insert(BookmarkRow(userID: userID, postID: postID))
                    .execute()
            } catch {
                print("❌ 북마크 추가 실패:", error)
                bookmarkedIDs.remove(postID)
            }
        }
    }
}

private struct BookmarkRow: Codable {
    let userID: UUID?
    let postID: UUID

    enum CodingKeys: String, CodingKey {
        case userID = "user_id"
        case postID = "post_id"
    }

    init(userID: UUID, postID: UUID) {
        self.userID = userID
        self.postID = postID
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        userID = try container.decodeIfPresent(UUID.self, forKey: .userID)
        postID = try container.decode(UUID.self, forKey: .postID)
    }
}
