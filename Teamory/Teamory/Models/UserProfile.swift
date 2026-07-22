//
//  UserProfile.swift
//  Teamory
//

import Foundation

struct UserProfile {
    var name: String
    var school: String
    var roles: [String]
    var techStack: [String]
    var bio: String
    var githubURL: String
    var portfolioURL: String
    var age: Int?
    var postCount: Int
    var applicationCount: Int
    var bookmarkCount: Int

    var initial: String { String(name.prefix(1)) }

    static let empty = UserProfile(
        name: "",
        school: "",
        roles: [],
        techStack: [],
        bio: "",
        githubURL: "",
        portfolioURL: "",
        age: nil,
        postCount: 0,
        applicationCount: 0,
        bookmarkCount: 0
    )
}
