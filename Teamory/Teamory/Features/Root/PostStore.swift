//
//  PostStore.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import Supabase

/// 모집글 목록을 화면 간에 공유하기 위한 전역 저장소.
@Observable
final class PostStore {
    var posts: [RecruitmentPost] = []
    var isLoading = false

    func post(id: RecruitmentPost.ID) -> RecruitmentPost? {
        posts.first { $0.id == id }
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let rows: [PostRow] = try await SupabaseManager.client
                .from("posts")
                .select("*, organizer:profiles(id, name, roles)")
                .order("created_at", ascending: false)
                .execute()
                .value
            posts = rows.map { $0.toRecruitmentPost() }
        } catch {
            print("❌ 모집글 조회 실패:", error)
        }
    }

    func add(_ post: RecruitmentPost) async {
        guard let userID = try? await SupabaseManager.client.auth.session.user.id else { return }
        do {
            try await SupabaseManager.client
                .from("posts")
                .insert(PostWriteRow(post: post, organizerID: userID))
                .execute()
            await load()
        } catch {
            print("❌ 모집글 작성 실패:", error)
        }
    }

    func update(_ post: RecruitmentPost) async {
        do {
            try await SupabaseManager.client
                .from("posts")
                .update(PostWriteRow(post: post, organizerID: post.organizer.id))
                .eq("id", value: post.id)
                .execute()
            await load()
        } catch {
            print("❌ 모집글 수정 실패:", error)
        }
    }
}

private let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.calendar = Calendar(identifier: .gregorian)
    formatter.dateFormat = "yyyy-MM-dd"
    formatter.timeZone = TimeZone(identifier: "UTC")
    return formatter
}()

private struct OrganizerRow: Codable {
    let id: UUID
    let name: String
    let roles: [String]
}

private struct PostRow: Codable {
    let id: UUID
    let category: String
    let title: String
    let description: String
    let deadlineDate: String
    let currentMembers: Int
    let maxMembers: Int
    let region: String
    let activityType: String
    let positions: [String]
    let techStack: [String]
    let organizer: OrganizerRow?

    enum CodingKeys: String, CodingKey {
        case id, category, title, description, region, positions, organizer
        case deadlineDate = "deadline_date"
        case currentMembers = "current_members"
        case maxMembers = "max_members"
        case activityType = "activity_type"
        case techStack = "tech_stack"
    }

    func toRecruitmentPost() -> RecruitmentPost {
        let deadline = dateFormatter.date(from: deadlineDate) ?? Date()
        let today = Calendar.current.startOfDay(for: Date())
        let deadlineInDays = max(0, Calendar.current.dateComponents([.day], from: today, to: Calendar.current.startOfDay(for: deadline)).day ?? 0)

        let organizerInfo = organizer
        return RecruitmentPost(
            id: id,
            category: RecruitmentCategory(rawValue: category) ?? .etc,
            title: title,
            deadlineInDays: deadlineInDays,
            organizer: Organizer(
                id: organizerInfo?.id ?? UUID(),
                name: organizerInfo?.name ?? "알 수 없음",
                role: organizerInfo?.roles.first ?? "",
                initial: String((organizerInfo?.name ?? "?").prefix(1))
            ),
            currentMembers: currentMembers,
            maxMembers: maxMembers,
            region: region,
            activityType: ActivityType(rawValue: activityType) ?? .offline,
            description: description,
            positions: positions,
            techStack: techStack
        )
    }
}

private struct PostWriteRow: Encodable {
    let id: UUID
    let organizerID: UUID
    let category: String
    let title: String
    let description: String
    let deadlineDate: String
    let currentMembers: Int
    let maxMembers: Int
    let region: String
    let activityType: String
    let positions: [String]
    let techStack: [String]

    enum CodingKeys: String, CodingKey {
        case id, category, title, description, region, positions
        case organizerID = "organizer_id"
        case deadlineDate = "deadline_date"
        case currentMembers = "current_members"
        case maxMembers = "max_members"
        case activityType = "activity_type"
        case techStack = "tech_stack"
    }

    init(post: RecruitmentPost, organizerID: UUID) {
        self.id = post.id
        self.organizerID = organizerID
        self.category = post.category.rawValue
        self.title = post.title
        self.description = post.description
        let deadline = Calendar.current.date(byAdding: .day, value: post.deadlineInDays, to: Date()) ?? Date()
        self.deadlineDate = dateFormatter.string(from: deadline)
        self.currentMembers = post.currentMembers
        self.maxMembers = post.maxMembers
        self.region = post.region
        self.activityType = post.activityType.rawValue
        self.positions = post.positions
        self.techStack = post.techStack
    }
}
