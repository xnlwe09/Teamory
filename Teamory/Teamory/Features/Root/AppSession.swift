//
//  AppSession.swift
//  Teamory
//

import Foundation
import Observation

/// 로그인 상태를 앱 전역에서 공유하기 위한 세션. 로그인/회원가입/로그아웃이 이 값을 갱신한다.
@Observable
final class AppSession {
    var isAuthenticated = false
}
