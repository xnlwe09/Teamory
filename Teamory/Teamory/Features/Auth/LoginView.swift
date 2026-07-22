//
//  LoginView.swift
//  Teamory
//

import SwiftUI

struct LoginView: View {
    @State private var viewModel = LoginViewModel()
    @Environment(AppSession.self) private var session

    let onAuthenticated: () -> Void

    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                header

                VStack(spacing: 16) {
                    AuthTextField(label: "이메일", placeholder: "example@teamory.com", text: $viewModel.email, keyboardType: .emailAddress)
                    AuthTextField(label: "비밀번호", placeholder: "비밀번호를 입력하세요", text: $viewModel.password, isSecure: true)

                    if let errorMessage = viewModel.errorMessage {
                        Text(errorMessage)
                            .font(.scDream(size: 13))
                            .foregroundStyle(.red)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }

                loginButton

                signUpLink
            }
            .padding(.horizontal, 24)
            .padding(.top, 60)
        }
        .background(Theme.Color.surface)
        .scrollDismissesKeyboard(.interactively)
    }

    private var header: some View {
        VStack(spacing: 12) {
            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(height: 28)

            Text("팀원을 찾고, 함께 만들어요")
                .font(.scDream(size: 14))
                .foregroundStyle(Theme.Color.textTertiary)
        }
    }

    private var loginButton: some View {
        Button {
            Task {
                if await viewModel.login() {
                    await session.refreshUserID()
                    onAuthenticated()
                }
            }
        } label: {
            Text("로그인")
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

    private var signUpLink: some View {
        HStack(spacing: 4) {
            Text("계정이 없으신가요?")
                .font(.scDream(size: 14))
                .foregroundStyle(Theme.Color.textTertiary)

            NavigationLink("회원가입") {
                SignUpView(onAuthenticated: onAuthenticated)
            }
            .font(.scDream(size: 14, weight: .semibold))
            .foregroundStyle(Theme.Color.brand)
        }
    }
}

#Preview {
    NavigationStack {
        LoginView {}
    }
    .environment(AppSession())
}
