//
//  RootTabView.swift
//  Teamory
//

import SwiftUI

struct RootTabView: View {
    @Environment(AppSession.self) private var session
    @State private var selection: TabItem = .home
    @State private var showCreatePost = false
    @State private var showWelcome = false
    @State private var showEditProfileFromWelcome = false
    @State private var homePath = NavigationPath()
    @State private var searchPath = NavigationPath()
    @State private var myPath = NavigationPath()

    @State private var tabBarHeight: CGFloat = 90
    private let bottomInsetScale: CGFloat = 2.0 / 3.0

    /// 탭바는 각 탭의 최상단 화면(push되지 않은 상태)에서만 보인다.
    private var isTabBarVisible: Bool {
        switch selection {
        case .home: return homePath.isEmpty
        case .search: return searchPath.isEmpty
        case .my: return myPath.isEmpty
        case .chat: return true
        }
    }

    var body: some View {
        GeometryReader { proxy in
            let bottomInset = proxy.safeAreaInsets.bottom * bottomInsetScale

            ZStack(alignment: .bottom) {
                content
                    .environment(\.tabBarBottomInset, isTabBarVisible ? tabBarHeight : 0)

                if isTabBarVisible {
                    CustomTabBar(selection: $selection, showChatBadge: true, bottomInset: bottomInset) {
                        showCreatePost = true
                    }
                    .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { newHeight in
                        tabBarHeight = newHeight
                    }
                }
            }
            .ignoresSafeArea(.container, edges: .bottom)
        }
        .sheet(isPresented: $showCreatePost) {
            NavigationStack {
                CreatePostView {}
            }
        }
        .sheet(isPresented: $showWelcome) {
            WelcomeIntroView {
                showWelcome = false
                showEditProfileFromWelcome = true
            }
        }
        .sheet(isPresented: $showEditProfileFromWelcome) {
            NavigationStack {
                EditProfileView()
            }
        }
        .task {
            if session.isNewUser {
                session.isNewUser = false
                showWelcome = true
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch selection {
        case .home:
            NavigationStack(path: $homePath) {
                HomeView()
            }
        case .search:
            NavigationStack(path: $searchPath) {
                SearchView()
            }
        case .chat:
            NavigationStack {
                UnderDevelopmentView(title: "채팅")
            }
        case .my:
            NavigationStack(path: $myPath) {
                MyPageView()
            }
        }
    }
}

#Preview {
    RootTabView()
        .environment(AppSession())
        .environment(BookmarkStore())
        .environment(ApplicationStore())
        .environment(ProfileStore())
        .environment(PostStore())
}
