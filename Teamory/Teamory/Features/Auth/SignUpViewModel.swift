//
//  SignUpViewModel.swift
//  Teamory
//

import Foundation
import Observation

@Observable
final class SignUpViewModel {
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var isSubmitting = false
    var showVerificationNotice = false
    var errorMessage: String?

    private let minPasswordLength = 8

    var canSubmit: Bool {
        email.contains("@")
            && password.count >= minPasswordLength
            && password == confirmPassword
    }

    func verifyIdentityTapped() {
        // 신원 인증은 아직 구현되지 않은 기능이라 안내만 노출한다.
        showVerificationNotice = true
    }

    func signUp() async -> Bool {
        isSubmitting = true
        defer { isSubmitting = false }
        errorMessage = nil
        // TODO: Supabase Auth 연동 후 실제 회원가입 API 호출로 교체
        try? await Task.sleep(for: .milliseconds(400))
        return true
    }
}
