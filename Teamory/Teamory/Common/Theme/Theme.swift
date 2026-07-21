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
