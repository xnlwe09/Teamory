//
//  AppRootView.swift
//  Teamory
//

import SwiftUI

struct AppRootView: View {
    @State private var session = AppSession()
    @State private var bookmarkStore = BookmarkStore()
    @State private var applicationStore = ApplicationStore()
    @State private var profileStore = ProfileStore()
    @State private var postStore = PostStore()

    var body: some View {
        Group {
            if session.isRestoringSession {
                ProgressView()
            } else if session.isAuthenticated {
                RootTabView()
            } else {
                NavigationStack {
                    LoginView {
                        session.isAuthenticated = true
                    }
                }
            }
        }
        .environment(session)
        .environment(bookmarkStore)
        .environment(applicationStore)
        .environment(profileStore)
        .environment(postStore)
        .task {
            await session.restoreSession()
        }
    }
}

#Preview {
    AppRootView()
}
