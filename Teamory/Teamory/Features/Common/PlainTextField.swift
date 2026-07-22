//
//  PlainTextField.swift
//  Teamory
//

import SwiftUI

/// TextField의 기본 prompt 색상이 시스템 틴트(파란색)로 보이는 문제를 피하기 위해
/// 플레이스홀더를 직접 오버레이로 그리는 텍스트 필드.
struct PlainTextField: View {
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty {
                Text(placeholder)
                    .font(.scDream(size: 14.5))
                    .foregroundStyle(Theme.Color.textTertiary)
            }

            TextField("", text: $text)
                .font(.scDream(size: 14.5))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(keyboardType)
        }
        .padding(14)
        .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
    }
}
