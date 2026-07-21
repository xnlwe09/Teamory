//
//  AuthTextField.swift
//  Teamory
//

import SwiftUI

/// 로그인/회원가입 화면에서 공통으로 쓰는 라벨 + 입력 필드.
struct AuthTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default

    @State private var isRevealed = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(label)
                .font(.scDream(size: 14, weight: .medium))
                .foregroundStyle(Theme.Color.textSecondary)

            HStack(spacing: 8) {
                Group {
                    if isSecure && !isRevealed {
                        SecureField(placeholder, text: $text)
                    } else {
                        TextField(placeholder, text: $text)
                    }
                }
                .font(.scDream(size: 15))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(keyboardType)

                if isSecure {
                    Button {
                        isRevealed.toggle()
                    } label: {
                        Image(systemName: isRevealed ? "eye" : "eye.slash")
                            .font(.system(size: 15))
                            .foregroundStyle(Theme.Color.textTertiary)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(14)
            .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }
}
