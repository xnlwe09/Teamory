//
//  MyPageView.swift
//  Teamory
//

import SwiftUI

struct MyPageView: View {
    @Environment(\.tabBarBottomInset) private var tabBarBottomInset
    @Environment(AppSession.self) private var session
    @Environment(BookmarkStore.self) private var bookmarkStore
    @Environment(ApplicationStore.self) private var applicationStore
    @Environment(ProfileStore.self) private var profileStore
    @Environment(PostStore.self) private var postStore
    @State private var showLogoutConfirmation = false

    private var myPostCount: Int {
        postStore.posts.filter { $0.organizer.id == session.userID }.count
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                profileCard(profileStore.profile)
                statRow()
                logoutButton
            }
        }
        .background(Theme.Color.surface)
        .navigationTitle("마이페이지")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: MyPageRoute.settings) {
                    Image(systemName: "gearshape")
                        .foregroundStyle(Theme.Color.brand)
                }
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            Color.clear.frame(height: tabBarBottomInset)
        }
        .navigationDestination(for: MyPageRoute.self) { route in
            switch route {
            case .editProfile: EditProfileView()
            case .myPosts: MyPostsView()
            case .applications: ApplicationsView()
            case .bookmarks: BookmarksView()
            case .settings: UnderDevelopmentView(title: "설정")
            }
        }
        .alert(
            "로그아웃 하시겠어요?",
            isPresented: $showLogoutConfirmation
        ) {
            Button("로그아웃", role: .destructive) {
                Task { await session.signOut() }
            }
            Button("취소", role: .cancel) {}
        }
        .task {
            await profileStore.load()
            await postStore.load()
        }
    }

    private var logoutButton: some View {
        Button {
            showLogoutConfirmation = true
        } label: {
            Text("로그아웃")
                .font(.scDream(size: 14.5, weight: .medium))
                .foregroundStyle(Theme.Color.textTertiary)
                .padding(.vertical, 16)
        }
    }

    private func profileCard(_ profile: UserProfile) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            HStack(spacing: 16) {
                Circle()
                    .fill(Theme.Color.brand)
                    .frame(width: 72, height: 72)
                    .overlay(
                        Text(profile.initial)
                            .font(.scDream(size: 24, weight: .semibold))
                            .foregroundStyle(.white)
                    )

                VStack(alignment: .leading, spacing: 4) {
                    Text(profile.name)
                        .font(.scDream(size: 19, weight: .semibold))
                    Text(profile.roles.joined(separator: " · "))
                        .font(.scDream(size: 14, weight: .medium))
                        .foregroundStyle(Theme.Color.brand)
                    Text(profile.school)
                        .font(.scDream(size: 13))
                        .foregroundStyle(Theme.Color.textTertiary)
                }

                Spacer(minLength: 0)
            }

            FlowLayout(spacing: 16) {
                ForEach(profile.techStack, id: \.self) { tech in
                    Text(tech)
                        .font(.scDream(size: 13.5))
                        .foregroundStyle(Theme.Color.textSecondary)
                }
            }

            NavigationLink(value: MyPageRoute.editProfile) {
                Text("프로필 수정")
                    .font(.scDream(size: 15, weight: .medium))
                    .foregroundStyle(.primary)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(Color.black.opacity(0.12), lineWidth: 1)
                    )
            }
        }
        .padding(20)
        .background(Theme.Color.background)
    }

    private func statRow() -> some View {
        HStack(spacing: 0) {
            NavigationLink(value: MyPageRoute.myPosts) {
                statItem(value: myPostCount, label: "내 모집글")
            }
            .buttonStyle(.plain)

            Divider().frame(height: 44)

            NavigationLink(value: MyPageRoute.applications) {
                statItem(value: applicationStore.applications.count, label: "지원 현황")
            }
            .buttonStyle(.plain)

            Divider().frame(height: 44)

            NavigationLink(value: MyPageRoute.bookmarks) {
                statItem(value: bookmarkStore.bookmarkedIDs.count, label: "북마크")
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 20)
        .overlay(alignment: .bottom) {
            Divider()
        }
    }

    private func statItem(value: Int, label: String) -> some View {
        VStack(spacing: 6) {
            Text("\(value)")
                .font(.scDream(size: 20, weight: .semibold))
                .foregroundStyle(Theme.Color.brand)
            Text(label)
                .font(.scDream(size: 13))
                .foregroundStyle(Theme.Color.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NavigationStack {
        MyPageView()
    }
    .environment(AppSession())
    .environment(BookmarkStore())
    .environment(ApplicationStore())
    .environment(ProfileStore())
}
