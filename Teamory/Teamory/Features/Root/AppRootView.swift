//
//  AppRootView.swift
//  Teamory
//

import SwiftUI

struct AppRootView: View {
    @State private var session = AppSession()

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
    }
}

#Preview {
    AppRootView()
}
