//
//  SupabaseManager.swift
//  Teamory
//

import Foundation
import Supabase

enum SupabaseManager {
    static let client: SupabaseClient = {
        guard
            let urlString = Bundle.main.infoDictionary?["SUPABASE_URL"] as? String,
            let components = URLComponents(string: urlString),
            let scheme = components.scheme,
            let host = components.host,
            let anonKey = Bundle.main.infoDictionary?["SUPABASE_ANON_KEY"] as? String,
            !urlString.isEmpty, !anonKey.isEmpty
        else {
            fatalError("SUPABASE_URL / SUPABASE_ANON_KEY가 설정되지 않았어요. Config/Secrets.xcconfig를 확인하세요.")
        }

        // Data API 페이지의 API URL은 /rest/v1/ 경로가 붙어 있을 수 있는데,
        // SupabaseClient는 프로젝트 기본 URL(scheme + host)만 받아야 한다.
        guard let baseURL = URL(string: "\(scheme)://\(host)") else {
            fatalError("SUPABASE_URL 형식이 올바르지 않아요: \(urlString)")
        }

        return SupabaseClient(supabaseURL: baseURL, supabaseKey: anonKey)
    }()
}
