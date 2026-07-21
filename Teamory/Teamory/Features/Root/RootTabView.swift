//
//  RootTabView.swift
//  Teamory
//

import SwiftUI

struct RootTabView: View {
    @State private var selection: TabItem = .home
    @State private var showCreatePost = false
    @State private var homePath = NavigationPath()

    @State private var tabBarHeight: CGFloat = 90
    private let bottomInsetScale: CGFloat = 2.0 / 3.0

    /// 탭바는 각 탭의 최상단 화면(push되지 않은 상태)에서만 보인다.
    private var isTabBarVisible: Bool {
        selection != .home || homePath.isEmpty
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
                UnderDevelopmentView(title: "모집글 작성")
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
            NavigationStack {
                UnderDevelopmentView(title: "검색")
            }
        case .chat:
            NavigationStack {
                UnderDevelopmentView(title: "채팅")
            }
        case .my:
            NavigationStack {
                UnderDevelopmentView(title: "MY")
            }
        }
    }
}

#Preview {
    RootTabView()
}
