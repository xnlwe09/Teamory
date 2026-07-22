//
//  LoginViewModel.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import Supabase

@Observable
final class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var isSubmitting = false
    var errorMessage: String?

    var canSubmit: Bool {
        email.contains("@") && !password.isEmpty
    }

    func login() async -> Bool {
        isSubmitting = true
        defer { isSubmitting = false }
        errorMessage = nil

        do {
            try await SupabaseManager.client.auth.signIn(email: email, password: password)
            return true
        } catch {
            print("❌ 로그인 실패:", error)
            errorMessage = "이메일 또는 비밀번호가 올바르지 않아요. (\(error.localizedDescription))"
            return false
        }
    }
}
