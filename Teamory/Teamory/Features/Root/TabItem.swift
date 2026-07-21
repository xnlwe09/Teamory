//
//  TabItem.swift
//  Teamory
//

import Foundation

enum TabItem: CaseIterable {
    case home
    case search
    case chat
    case my

    var title: String {
        switch self {
        case .home: return "홈"
        case .search: return "검색"
        case .chat: return "채팅"
        case .my: return "MY"
        }
    }

    var symbolName: String {
        switch self {
        case .home: return "house.fill"
        case .search: return "magnifyingglass"
        case .chat: return "message.fill"
        case .my: return "person.fill"
        }
    }
}
