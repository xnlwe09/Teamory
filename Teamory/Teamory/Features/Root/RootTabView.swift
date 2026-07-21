//
//  RootTabView.swift
//  Teamory
//

import SwiftUI

struct RootTabView: View {
    @State private var selection: TabItem = .home
    @State private var showCreatePost = false

    var body: some View {
        content
            .safeAreaInset(edge: .bottom, spacing: 0) {
                CustomTabBar(selection: $selection, showChatBadge: true) {
                    showCreatePost = true
                }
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
