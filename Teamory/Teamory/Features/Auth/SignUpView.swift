//
//  SignUpView.swift
//  Teamory
//

import SwiftUI

struct SignUpView: View {
    @State private var viewModel = SignUpViewModel()
    @Environment(\.dismiss) private var dismiss
    @Environment(AppSession.self) private var session

    let onAuthenticated: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                VStack(alignment: .leading, spacing: 16) {
                    AuthTextField(label: "이름", placeholder: "실명을 입력하세요", text: $viewModel.name)
                    AuthTextField(label: "이메일", placeholder: "example@teamory.com", text: $viewModel.email, keyboardType: .emailAddress)
                    AuthTextField(label: "비밀번호", placeholder: "8자 이상 입력하세요", text: $viewModel.password, isSecure: true)
                    AuthTextField(label: "비밀번호 확인", placeholder: "비밀번호를 다시 입력하세요", text: $viewModel.confirmPassword, isSecure: true)
                }

                identityVerificationSection

                if let errorMessage = viewModel.errorMessage {
                    Text(errorMessage)
                        .font(.scDream(size: 13))
                        .foregroundStyle(.red)
                }

                signUpButton
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .scrollDismissesKeyboard(.interactively)
        .navigationTitle("회원가입")
        .navigationBarTitleDisplayMode(.inline)
        .alert("본인 인증", isPresented: $viewModel.showVerificationNotice) {
            Button("확인", role: .cancel) {}
        } message: {
            Text("준비 중인 기능이에요.")
        }
    }

    private var identityVerificationSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("본인 인증")
                .font(.scDream(size: 14, weight: .medium))
                .foregroundStyle(Theme.Color.textSecondary)

            Button {
                viewModel.verifyIdentityTapped()
            } label: {
                HStack {
                    Text("휴대폰 본인 인증하기")
                        .font(.scDream(size: 15))
                        .foregroundStyle(.primary)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(Theme.Color.textTertiary)
                }
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
        }
    }

    private var signUpButton: some View {
        Button {
            Task {
                if await viewModel.signUp() {
                    await session.refreshUserID()
                    session.isNewUser = true
                    onAuthenticated()
                }
            }
        } label: {
            Text("가입하기")
                .font(.scDream(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    viewModel.canSubmit ? Theme.Color.brand : Theme.Color.textTertiary.opacity(0.4),
                    in: RoundedRectangle(cornerRadius: Theme.Radius.button)
                )
        }
        .disabled(!viewModel.canSubmit || viewModel.isSubmitting)
    }
}

#Preview {
    NavigationStack {
        SignUpView {}
    }
    .environment(AppSession())
}
