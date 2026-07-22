//
//  PostDetailView.swift
//  Teamory
//

import SwiftUI

struct PostDetailView: View {
    @State private var viewModel: PostDetailViewModel
    @Environment(BookmarkStore.self) private var bookmarkStore
    @Environment(ApplicationStore.self) private var applicationStore
    let isOwnedByMe: Bool

    init(post: RecruitmentPost, isOwnedByMe: Bool = false) {
        _viewModel = State(initialValue: PostDetailViewModel(post: post))
        self.isOwnedByMe = isOwnedByMe
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                cover

                VStack(alignment: .leading, spacing: 24) {
                    header
                    organizerCard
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
                if isOwnedByMe {
                    NavigationLink(value: PostManageRoute.edit(viewModel.post)) {
                        Image(systemName: "pencil")
                            .foregroundStyle(.white)
                            .frame(width: 36, height: 36)
                            .background(.black.opacity(0.25), in: Circle())
                    }
                } else {
                    BookmarkButton(isBookmarked: bookmarkStore.isBookmarked(viewModel.post.id)) {
                        Task { await bookmarkStore.toggle(viewModel.post.id) }
                    }
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            if isOwnedByMe {
                ownerActionButtons
            } else {
                applyButton
            }
        }
        .navigationDestination(for: ApplyRoute.self) { route in
            ApplyView(post: route.post, existingApplication: route.existingApplication) { draft in
                applicationStore.submit(post: route.post, draft: draft)
            }
        }
        .navigationDestination(for: PostManageRoute.self) { route in
            switch route {
            case .edit(let post):
                CreatePostView(existingPost: post)
            case .applicants(let post):
                ApplicantsView(post: post)
            }
        }
        .alert(
            "지원을 취소하시겠어요?",
            isPresented: $viewModel.showCancelConfirmation
        ) {
            Button("지원 취소", role: .destructive) {
                viewModel.confirmCancelApplication(applicationStore: applicationStore)
            }
            Button("닫기", role: .cancel) {}
        }
        .alert(
            "모집을 마감하시겠어요?",
            isPresented: $viewModel.showCloseConfirmation
        ) {
            Button("마감하기", role: .destructive) {
                viewModel.confirmCloseRecruitment()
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
        if applicationStore.isApplied(to: viewModel.post.id) {
            HStack(spacing: 10) {
                Button {
                    viewModel.cancelButtonTapped()
                } label: {
                    applyButtonLabel(title: "지원 취소하기", background: Theme.Color.textTertiary)
                }
                .disabled(viewModel.isSubmitting)

                NavigationLink(value: ApplyRoute(post: viewModel.post, existingApplication: applicationStore.application(for: viewModel.post.id)?.draft)) {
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

    private var ownerActionButtons: some View {
        HStack(spacing: 10) {
            Button {
                viewModel.closeButtonTapped()
            } label: {
                Text(viewModel.isClosed ? "마감됨" : "모집 마감하기")
                    .font(.scDream(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Theme.Color.textTertiary, in: RoundedRectangle(cornerRadius: Theme.Radius.button))
            }
            .disabled(viewModel.isClosed || viewModel.isSubmitting)

            NavigationLink(value: PostManageRoute.applicants(viewModel.post)) {
                Text("지원 확인")
                    .font(.scDream(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .background(Theme.Color.brand, in: RoundedRectangle(cornerRadius: Theme.Radius.button))
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .background(Theme.Color.surface)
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
    .environment(BookmarkStore())
    .environment(ApplicationStore())
    .environment(PostStore())
}
