//
//  LoginViewModel.swift
//  Teamory
//

import Foundation
import Observation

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
        // TODO: Supabase Auth 연동 후 실제 로그인 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(400))
        return true
    }
}
