//
//  UnderDevelopmentView.swift
//  Teamory
//

import SwiftUI

/// 아직 구현되지 않은 기능(채팅, 신원 인증 등)에 공통으로 사용하는 안내 화면.
struct UnderDevelopmentView: View {
    var title: String = "준비 중인 기능이에요"

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "hammer")
                .font(.system(size: 32, weight: .medium))
                .foregroundStyle(Theme.Color.textTertiary)
            Text("This feature is currently under development.")
                .font(.scDream(size: 15, weight: .medium))
                .foregroundStyle(Theme.Color.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Color.surface)
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
