//
//  ApplicationsView.swift
//  Teamory
//

import SwiftUI

struct ApplicationsView: View {
    @Environment(ApplicationStore.self) private var applicationStore

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(applicationStore.applications) { application in
                    NavigationLink(value: application.post) {
                        applicationCard(application)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle("지원 현황")
        .navigationBarTitleDisplayMode(.inline)
        .navigationDestination(for: RecruitmentPost.self) { post in
            PostDetailView(post: post)
        }
        .overlay {
            if applicationStore.applications.isEmpty {
                EmptyStateView(message: "지원한 모집글이 없어요")
            }
        }
    }

    private func applicationCard(_ application: SubmittedApplication) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(application.post.title)
                        .font(.scDream(size: 16, weight: .semibold))
                        .foregroundStyle(.primary)
                        .lineLimit(2)
                    Text("\(application.post.category.rawValue) · \(application.post.region)")
                        .font(.scDream(size: 13))
                        .foregroundStyle(Theme.Color.textTertiary)
                }

                Spacer(minLength: 8)

                statusBadge(application.status)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.Color.surface, in: RoundedRectangle(cornerRadius: Theme.Radius.card))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.Radius.card)
                .stroke(Color.black.opacity(0.06), lineWidth: 1)
        )
    }

    private func statusBadge(_ status: ApplicationStatus) -> some View {
        Text(status.rawValue)
            .font(.scDream(size: 12.5, weight: .semibold))
            .foregroundStyle(statusColor(status))
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(Capsule().fill(statusColor(status).opacity(0.1)))
    }

    private func statusColor(_ status: ApplicationStatus) -> Color {
        switch status {
        case .pending: return Theme.Color.textTertiary
        case .accepted: return Theme.Color.brand
        case .rejected: return .red
        }
    }
}

#Preview {
    NavigationStack {
        ApplicationsView()
    }
    .environment(ApplicationStore())
}
