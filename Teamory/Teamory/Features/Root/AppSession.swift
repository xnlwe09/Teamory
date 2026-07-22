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
    private(set) var userID: UUID?

    /// 앱 시작 시 이미 로그인된 세션이 있는지 확인한다.
    func restoreSession() async {
        defer { isRestoringSession = false }
        if let session = try? await SupabaseManager.client.auth.session {
            isAuthenticated = true
            userID = session.user.id
        } else {
            isAuthenticated = false
        }
    }

    /// 로그인/회원가입 직후 현재 사용자 id를 갱신한다.
    func refreshUserID() async {
        userID = try? await SupabaseManager.client.auth.session.user.id
    }

    func signOut() async {
        try? await SupabaseManager.client.auth.signOut()
        isAuthenticated = false
        userID = nil
    }
}
