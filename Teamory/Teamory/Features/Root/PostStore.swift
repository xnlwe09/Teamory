//
//  PostStore.swift
//  Teamory
//

import Foundation
import Observation

/// 모집글 목록을 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class PostStore {
    var posts: [RecruitmentPost] = MockPostRepository.posts

    func post(id: RecruitmentPost.ID) -> RecruitmentPost? {
        posts.first { $0.id == id }
    }

    func add(_ post: RecruitmentPost) {
        posts.insert(post, at: 0)
    }

    func update(_ post: RecruitmentPost) {
        guard let index = posts.firstIndex(where: { $0.id == post.id }) else { return }
        posts[index] = post
    }
}
