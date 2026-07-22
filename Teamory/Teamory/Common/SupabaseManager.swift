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
            let url = URL(string: urlString),
            let anonKey = Bundle.main.infoDictionary?["SUPABASE_ANON_KEY"] as? String,
            !urlString.isEmpty, !anonKey.isEmpty
        else {
            fatalError("SUPABASE_URL / SUPABASE_ANON_KEY가 설정되지 않았어요. Config/Secrets.xcconfig를 확인하세요.")
        }

        return SupabaseClient(supabaseURL: url, supabaseKey: anonKey)
    }()
}
