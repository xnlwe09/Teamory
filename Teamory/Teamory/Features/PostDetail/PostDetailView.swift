//
//  PostDetailView.swift
//  Teamory
//

import SwiftUI

struct PostDetailView: View {
    @State private var viewModel: PostDetailViewModel

    init(post: RecruitmentPost) {
        _viewModel = State(initialValue: PostDetailViewModel(post: post))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                cover

                VStack(alignment: .leading, spacing: 24) {
                    header
                    organizerCard
                    memberProgress
                    infoBoxes
                    descriptionSection
                    positionsSection
                    techStackSection
                }
                .padding(20)
            }
        }
        .background(Theme.Color.surface)
        .ignoresSafeArea(edges: .top)
        .toolbarBackground(.hidden, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                BookmarkButton(isBookmarked: viewModel.post.isBookmarked) {
                    viewModel.toggleBookmark()
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            applyButton
        }
        .navigationDestination(for: ApplyRoute.self) { route in
            ApplyView(post: route.post, existingApplication: route.existingApplication) { draft in
                viewModel.didSubmitApplication(draft)
            }
        }
        .confirmationDialog(
            "지원을 취소하시겠어요?",
            isPresented: $viewModel.showCancelConfirmation,
            titleVisibility: .visible
        ) {
            Button("지원 취소", role: .destructive) {
                viewModel.confirmCancelApplication()
            }
            Button("닫기", role: .cancel) {}
        }
    }

    private var cover: some View {
        RecruitmentCoverView(category: viewModel.post.category, height: 260)
    }

    private var header: some View {
        HStack(alignment: .top) {
            Text(viewModel.post.title)
                .font(.scDream(size: 21, weight: .semibold))
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 8)

            Text(viewModel.post.dDayText)
                .font(.scDream(size: 13, weight: .medium))
                .foregroundStyle(Theme.Color.brand)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(Capsule().fill(Theme.Color.brand.opacity(0.1)))
        }
    }

    private var organizerCard: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(Theme.Color.brand.opacity(0.15))
                .frame(width: 44, height: 44)
                .overlay(
                    Text(viewModel.post.organizer.initial)
                        .font(.scDream(size: 17, weight: .semibold))
                        .foregroundStyle(Theme.Color.brand)
                )

            VStack(alignment: .leading, spacing: 2) {
                Text(viewModel.post.organizer.name)
                    .font(.scDream(size: 15, weight: .medium))
                Text(viewModel.post.organizer.role)
                    .font(.scDream(size: 13))
                    .foregroundStyle(Theme.Color.textTertiary)
            }

            Spacer()

            Button("프로필") {}
                .font(.scDream(size: 13, weight: .medium))
                .foregroundStyle(Theme.Color.brand)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Capsule().fill(Theme.Color.brand.opacity(0.1)))
        }
        .padding(14)
        .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
    }

    private var memberProgress: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("팀원 현황")
                    .font(.scDream(size: 15, weight: .medium))
                Spacer()
                Text("\(viewModel.post.currentMembers) / \(viewModel.post.maxMembers)명")
                    .font(.scDream(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.Color.brand)
            }

            ProgressView(value: Double(viewModel.post.currentMembers), total: Double(viewModel.post.maxMembers))
                .tint(Theme.Color.brand)
        }
    }

    private var infoBoxes: some View {
        HStack(spacing: 10) {
            infoBox(title: "지역", value: viewModel.post.region, systemImage: "mappin.circle")
            infoBox(title: "활동 방식", value: viewModel.post.activityType.rawValue, systemImage: "house")
        }
    }

    private func infoBox(title: String, value: String, systemImage: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Label(title, systemImage: systemImage)
                .font(.scDream(size: 12.5))
                .foregroundStyle(Theme.Color.textTertiary)
            Text(value)
                .font(.scDream(size: 15, weight: .semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
    }

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("모집 소개")
                .font(.scDream(size: 17, weight: .semibold))
            Text(viewModel.post.description)
                .font(.scDream(size: 14.5))
                .foregroundStyle(Theme.Color.textSecondary)
                .lineSpacing(4)
        }
    }

    private var positionsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("모집 포지션")
                .font(.scDream(size: 17, weight: .semibold))
            FlowTags(tags: viewModel.post.positions, style: .blue)
        }
    }

    private var techStackSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("기술 스택")
                .font(.scDream(size: 17, weight: .semibold))
            FlowTags(tags: viewModel.post.techStack, style: .gray)
        }
    }

    @ViewBuilder
    private var applyButton: some View {
        if viewModel.hasApplied {
            HStack(spacing: 10) {
                Button {
                    viewModel.cancelButtonTapped()
                } label: {
                    applyButtonLabel(title: "지원 취소하기", background: Theme.Color.textTertiary)
                }
                .disabled(viewModel.isSubmitting)

                NavigationLink(value: ApplyRoute(post: viewModel.post, existingApplication: viewModel.application)) {
                    Image(systemName: "pencil")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Theme.Color.brand)
                        .frame(width: 52, height: 52)
                        .background(Theme.Color.brand.opacity(0.1), in: Circle())
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .background(Theme.Color.surface)
        } else {
            NavigationLink(value: ApplyRoute(post: viewModel.post)) {
                applyButtonLabel(title: "지원하기", background: Theme.Color.brand)
            }
            .padding(.horizontal, 20)
            .padding(.top, 12)
            .background(Theme.Color.surface)
        }
    }

    private func applyButtonLabel(title: String, background: Color) -> some View {
        Text(title)
            .font(.scDream(size: 16, weight: .semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(background, in: RoundedRectangle(cornerRadius: Theme.Radius.button))
    }
}

#Preview {
    NavigationStack {
        PostDetailView(post: MockPostRepository.posts[0])
    }
}
