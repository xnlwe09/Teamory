//
//  RootTabView.swift
//  Teamory
//

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            Tab("홈", systemImage: "house.fill") {
                NavigationStack {
                    HomeView()
                }
            }

            Tab("검색", systemImage: "magnifyingglass") {
                NavigationStack {
                    UnderDevelopmentView(title: "검색")
                }
            }

            Tab("모집", systemImage: "plus.circle.fill") {
                NavigationStack {
                    UnderDevelopmentView(title: "모집글 작성")
                }
            }

            Tab("채팅", systemImage: "message.fill") {
                NavigationStack {
                    UnderDevelopmentView(title: "채팅")
                }
            }

            Tab("MY", systemImage: "person.fill") {
                NavigationStack {
                    UnderDevelopmentView(title: "MY")
                }
            }
        }
        .tint(Theme.Color.brand)
    }
}

#Preview {
    RootTabView()
}
