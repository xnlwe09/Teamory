//
//  SignUpViewModel.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import Supabase

@Observable
final class SignUpViewModel {
    var name: String = ""
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var isSubmitting = false
    var showVerificationNotice = false
    var errorMessage: String?

    private let minPasswordLength = 8

    var canSubmit: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
            && email.contains("@")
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

        do {
            // profiles row는 DB 트리거(on_auth_user_created)가 metadata의 name으로 자동 생성한다.
            _ = try await SupabaseManager.client.auth.signUp(
                email: email,
                password: password,
                data: ["name": .string(name.trimmingCharacters(in: .whitespaces))]
            )
            return true
        } catch {
            print("❌ 회원가입 실패:", error)
            errorMessage = "회원가입에 실패했어요. (\(error.localizedDescription))"
            return false
        }
    }
}
