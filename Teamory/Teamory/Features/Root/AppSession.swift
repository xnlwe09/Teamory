//
//  AppSession.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import Supabase

/// 로그인 상태를 앱 전역에서 공유하기 위한 세션. 로그인/회원가입/로그아웃이 이 값을 갱신한다.
@Observable
final class AppSession {
    var isAuthenticated = false
    var isNewUser = false
    private(set) var isRestoringSession = true

    /// 앱 시작 시 이미 로그인된 세션이 있는지 확인한다.
    func restoreSession() async {
        defer { isRestoringSession = false }
        isAuthenticated = (try? await SupabaseManager.client.auth.session) != nil
    }

    func signOut() async {
        try? await SupabaseManager.client.auth.signOut()
        isAuthenticated = false
    }
}
