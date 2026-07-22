//
//  ApplicantsView.swift
//  Teamory
//

import SwiftUI

struct ApplicantsView: View {
    let post: RecruitmentPost
    @Environment(ApplicationStore.self) private var applicationStore

    private var applicants: [SubmittedApplication] {
        applicationStore.applications(for: post.id)
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(applicants) { applicant in
                    ApplicantCard(applicant: applicant)
                }
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle("지원자 목록")
        .navigationBarTitleDisplayMode(.inline)
        .overlay {
            if applicants.isEmpty {
                EmptyStateView(message: "아직 지원자가 없어요")
            }
        }
    }
}

private struct ApplicantCard: View {
    let applicant: SubmittedApplication
    @Environment(ApplicationStore.self) private var applicationStore

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                Circle()
                    .fill(Theme.Color.brand.opacity(0.15))
                    .frame(width: 44, height: 44)
                    .overlay(
                        Text(String(applicant.applicantName.prefix(1)))
                            .font(.scDream(size: 17, weight: .semibold))
                            .foregroundStyle(Theme.Color.brand)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    Text(applicant.applicantName)
                        .font(.scDream(size: 15, weight: .semibold))
                    Text(applicant.draft.selectedPositions.joined(separator: ", "))
                        .font(.scDream(size: 13))
                        .foregroundStyle(Theme.Color.textTertiary)
                }

                Spacer(minLength: 0)

                statusBadge
            }

            FlowLayout(spacing: 8) {
                ForEach(Array(applicant.draft.selectedTechStack), id: \.self) { tech in
                    TagChip(text: tech, style: .gray)
                }
            }

            Text(applicant.draft.introduction)
                .font(.scDream(size: 14))
                .foregroundStyle(Theme.Color.textSecondary)
                .lineLimit(3)

            actionRow
        }
        .padding(16)
        .background(Theme.Color.surface, in: RoundedRectangle(cornerRadius: Theme.Radius.card))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.card)
                .stroke(Color.black.opacity(0.06), lineWidth: 1)
        )
    }

    private var statusBadge: some View {
        Text(applicant.status.rawValue)
            .font(.scDream(size: 12.5, weight: .semibold))
            .foregroundStyle(statusColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Capsule().fill(statusColor.opacity(0.1)))
    }

    private var statusColor: Color {
        switch applicant.status {
        case .pending: return Theme.Color.textTertiary
        case .accepted: return Theme.Color.brand
        case .rejected: return .red
        }
    }

    @ViewBuilder
    private var actionRow: some View {
        if applicant.status == .pending {
            HStack(spacing: 8) {
                Button {
                    applicationStore.updateStatus(applicant.id, to: .rejected)
                } label: {
                    actionLabel(title: "거절", background: Theme.Color.background, foreground: Theme.Color.textSecondary)
                }
                .buttonStyle(.plain)

                Button {
                    applicationStore.updateStatus(applicant.id, to: .accepted)
                } label: {
                    actionLabel(title: "수락", background: Theme.Color.brand, foreground: .white)
                }
                .buttonStyle(.plain)

                chatLink
            }
        } else {
            HStack {
                chatLink
            }
        }
    }

    private var chatLink: some View {
        NavigationLink {
            UnderDevelopmentView(title: "채팅")
        } label: {
            actionLabel(title: "채팅하기", background: Theme.Color.background, foreground: Theme.Color.textSecondary)
        }
    }

    private func actionLabel(title: String, background: Color, foreground: Color) -> some View {
        Text(title)
            .font(.scDream(size: 13.5, weight: .semibold))
            .foregroundStyle(foreground)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(background, in: RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    NavigationStack {
        ApplicantsView(post: MockPostRepository.posts[0])
    }
    .environment(ApplicationStore())
}
