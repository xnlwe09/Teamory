//
//  Theme.swift
//  Teamory
//

import SwiftUI

enum Theme {
    enum Color {
        static let brand = SwiftUI.Color("1161E2")
        static let surface = SwiftUI.Color("Color")
        static let background = SwiftUI.Color("F7F8FA")
        static let textSecondary = SwiftUI.Color("555555")
        static let textTertiary = SwiftUI.Color("888888")

        static let coverGradient = LinearGradient(
            colors: [SwiftUI.Color(red: 0.55, green: 0.56, blue: 0.93), SwiftUI.Color(red: 0.42, green: 0.40, blue: 0.90)],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    enum Radius {
        static let card: CGFloat = 16
        static let chip: CGFloat = 20
        static let button: CGFloat = 14
    }
}

extension Font {
    /// S-Core Dream 폰트. 시스템 폰트 굵기를 가장 가까운 SCDream 웨이트로 매핑한다.
    static func scDream(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .custom(weight.scDreamPostScriptName, size: size)
    }
}

private extension Font.Weight {
    var scDreamPostScriptName: String {
        switch self {
        case .ultraLight: return "S-CoreDream-1Thin"
        case .thin: return "S-CoreDream-2ExtraLight"
        case .light: return "S-CoreDream-3Light"
        case .regular: return "S-CoreDream-4Regular"
        case .medium: return "S-CoreDream-5Medium"
        case .semibold: return "S-CoreDream-6Bold"
        case .bold: return "S-CoreDream-7ExtraBold"
        case .heavy: return "S-CoreDream-8Heavy"
        case .black: return "S-CoreDream-9Black"
        default: return "S-CoreDream-4Regular"
        }
    }
}
