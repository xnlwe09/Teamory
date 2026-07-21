//
//  MockPostRepository.swift
//  Teamory
//

import Foundation

/// Supabase 연동 전까지 홈/상세 화면을 채우는 임시 데이터 소스.
enum MockPostRepository {
    static let posts: [RecruitmentPost] = [
        RecruitmentPost(
            category: .contest,
            title: "2024 공개SW 개발자대회 팀원 모집",
            deadlineInDays: 12,
            organizer: Organizer(name: "김민준", role: "Backend", initial: "김"),
            currentMembers: 2,
            maxMembers: 4,
            region: "서울",
            activityType: .offline,
            description: "공개SW 개발자대회를 함께 준비할 팀원을 모집합니다. 오픈소스 기여 경험이 있으신 분이면 더욱 좋습니다. 매주 1회 정기 미팅 예정이며, 열정적인 분들과 함께하고 싶습니다.",
            positions: ["iOS", "Backend", "UI/UX Designer"],
            techStack: ["Swift", "UIKit", "SnapKit", "Node.js"]
        ),
        RecruitmentPost(
            category: .capstone,
            title: "졸업 프로젝트 AI 서비스 개발팀",
            deadlineInDays: 5,
            organizer: Organizer(name: "이서연", role: "PM", initial: "이"),
            currentMembers: 3,
            maxMembers: 5,
            region: "서울",
            activityType: .hybrid,
            description: "AI 기반 서비스를 만드는 졸업 프로젝트 팀원을 모집합니다. 데이터 파이프라인과 모델 서빙 경험이 있으면 좋습니다.",
            positions: ["Backend", "AI/ML"],
            techStack: ["Python", "FastAPI", "PyTorch"]
        ),
        RecruitmentPost(
            category: .hackathon,
            title: "24시간 해커톤 함께할 프론트엔드 구합니다",
            deadlineInDays: 3,
            organizer: Organizer(name: "박도윤", role: "Frontend", initial: "박"),
            currentMembers: 1,
            maxMembers: 4,
            region: "온라인",
            activityType: .online,
            description: "빠르게 프로토타입을 만들어보는 해커톤입니다. React 경험자를 우대합니다.",
            positions: ["Frontend", "Designer"],
            techStack: ["React", "TypeScript"]
        )
    ]
}
