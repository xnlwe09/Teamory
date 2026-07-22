//
//  ProfileStore.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import Supabase

/// 내 프로필 정보를 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class ProfileStore {
    var profile = UserProfile.empty
    var isLoading = false

    func load() async {
        guard let userID = try? await SupabaseManager.client.auth.session.user.id else { return }
        isLoading = true
        defer { isLoading = false }

        do {
            let row = try await SupabaseManager.client
                .from("profiles")
                .select()
                .eq("id", value: userID)
                .single()
                .execute()
                .value as ProfileRow
            profile = row.toUserProfile()
        } catch {
            print("❌ 프로필 조회 실패:", error)
        }
    }

    func save() async {
        guard let userID = try? await SupabaseManager.client.auth.session.user.id else { return }
        do {
            try await SupabaseManager.client
                .from("profiles")
                .update(ProfileRow(profile: profile, id: userID))
                .eq("id", value: userID)
                .execute()
        } catch {
            print("❌ 프로필 저장 실패:", error)
        }
    }
}

private struct ProfileRow: Codable {
    let id: UUID
    let name: String
    let school: String
    let roles: [String]
    let techStack: [String]
    let bio: String
    let githubURL: String
    let portfolioURL: String
    let age: Int?

    enum CodingKeys: String, CodingKey {
        case id, name, school, roles, bio, age
        case techStack = "tech_stack"
        case githubURL = "github_url"
        case portfolioURL = "portfolio_url"
    }

    init(profile: UserProfile, id: UUID) {
        self.id = id
        self.name = profile.name
        self.school = profile.school
        self.roles = profile.roles
        self.techStack = profile.techStack
        self.bio = profile.bio
        self.githubURL = profile.githubURL
        self.portfolioURL = profile.portfolioURL
        self.age = profile.age
    }

    func toUserProfile() -> UserProfile {
        UserProfile(
            name: name,
            school: school,
            roles: roles,
            techStack: techStack,
            bio: bio,
            githubURL: githubURL,
            portfolioURL: portfolioURL,
            age: age,
            postCount: 0,
            applicationCount: 0,
            bookmarkCount: 0
        )
    }
}
