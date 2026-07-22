//
//  SignUpViewModel.swift
//  Teamory
//

import Auth
import Foundation
import Observation
import PostgREST
import Supabase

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

        do {
            let response = try await SupabaseManager.client.auth.signUp(email: email, password: password)
            let defaultName = String(email.split(separator: "@").first ?? "사용자")
            try await SupabaseManager.client
                .from("profiles")
                .insert(NewProfileRow(id: response.user.id, name: defaultName))
                .execute()
            return true
        } catch {
            print("❌ 회원가입 실패:", error)
            errorMessage = "회원가입에 실패했어요. (\(error.localizedDescription))"
            return false
        }
    }
}

private struct NewProfileRow: Encodable {
    let id: UUID
    let name: String
}
