//
//  TabBarBottomInsetKey.swift
//  Teamory
//

import SwiftUI

private struct TabBarBottomInsetKey: EnvironmentKey {
    static let defaultValue: CGFloat = 0
}

extension EnvironmentValues {
    /// 화면 최상단 탭에서 커스텀 탭바가 가리는 높이. 각 탭의 루트 화면이 스크롤 콘텐츠 하단 여백으로 사용한다.
    var tabBarBottomInset: CGFloat {
        get { self[TabBarBottomInsetKey.self] }
        set { self[TabBarBottomInsetKey.self] = newValue }
    }
}
