//
//  WelcomeIntroView.swift
//  Teamory
//

import SwiftUI

/// 회원가입 직후 한 번 노출되는 프로필 작성 유도 화면.
struct WelcomeIntroView: View {
    @Environment(\.dismiss) private var dismiss
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Spacer()

            Text("🎉")
                .font(.system(size: 48))

            Text("환영해요!")
                .font(.scDream(size: 22, weight: .semibold))

            Text("나를 소개해보세요!\n역할과 기술 스택을 알려주면\n더 잘 맞는 팀을 찾을 수 있어요")
                .font(.scDream(size: 15))
                .foregroundStyle(Theme.Color.textSecondary)
                .multilineTextAlignment(.center)
                .lineSpacing(4)

            Spacer()

            Button(action: onStart) {
                Text("프로필 작성하기")
                    .font(.scDream(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Theme.Color.brand, in: RoundedRectangle(cornerRadius: Theme.Radius.button))
            }

            Button("나중에 할게요") {
                dismiss()
            }
            .font(.scDream(size: 14, weight: .medium))
            .foregroundStyle(Theme.Color.textTertiary)
        }
        .padding(24)
        .background(Theme.Color.surface)
    }
}

#Preview {
    WelcomeIntroView {}
}
