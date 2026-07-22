//
//  AppRootView.swift
//  Teamory
//

import SwiftUI

struct AppRootView: View {
    @State private var session = AppSession()
    @State private var bookmarkStore = BookmarkStore()
    @State private var applicationStore = ApplicationStore()

    var body: some View {
        Group {
            if session.isAuthenticated {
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
    }
}

#Preview {
    AppRootView()
}
