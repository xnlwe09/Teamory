//
//  RootTabView.swift
//  Teamory
//

import SwiftUI

struct RootTabView: View {
    @State private var selection: TabItem = .home
    @State private var showCreatePost = false

    @State private var tabBarHeight: CGFloat = 90
    private let bottomInsetScale: CGFloat = 2.0 / 3.0

    var body: some View {
        GeometryReader { proxy in
            let bottomInset = proxy.safeAreaInsets.bottom * bottomInsetScale

            ZStack(alignment: .bottom) {
                content
                    .safeAreaInset(edge: .bottom, spacing: 0) {
                        Color.clear.frame(height: tabBarHeight)
                    }

                CustomTabBar(selection: $selection, showChatBadge: true, bottomInset: bottomInset) {
                    showCreatePost = true
                }
                .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { newHeight in
                    tabBarHeight = newHeight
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
            NavigationStack {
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
