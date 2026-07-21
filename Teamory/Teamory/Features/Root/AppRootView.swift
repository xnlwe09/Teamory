//
//  AppRootView.swift
//  Teamory
//

import SwiftUI

struct AppRootView: View {
    @State private var isAuthenticated = false

    var body: some View {
        if isAuthenticated {
            RootTabView()
        } else {
            NavigationStack {
                LoginView {
                    isAuthenticated = true
                }
            }
        }
    }
}

#Preview {
    AppRootView()
}
