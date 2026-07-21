//
//  ApplyView.swift
//  Teamory
//

import SwiftUI

struct ApplyView: View {
    @State private var viewModel: ApplyViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var isIntroductionFocused: Bool

    let onSubmitted: (ApplicationDraft) -> Void

    init(post: RecruitmentPost, existingApplication: ApplicationDraft? = nil, onSubmitted: @escaping (ApplicationDraft) -> Void) {
        _viewModel = State(initialValue: ApplyViewModel(post: post, existingApplication: existingApplication))
        self.onSubmitted = onSubmitted
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                postSummary
                positionSection
                techStackSection
                introductionSection
                portfolioSection
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle(viewModel.isEditing ? "지원서 수정" : "지원하기")
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .bottom) {
            submitButton
        }
    }

    private var postSummary: some View {
        HStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 12)
                .fill(Theme.Color.coverGradient)
                .frame(width: 52, height: 52)

            VStack(alignment: .leading, spacing: 4) {
                Text(viewModel.post.title)
                    .font(.scDream(size: 15, weight: .semibold))
                    .lineLimit(1)
                Text("\(viewModel.post.category.rawValue) · \(viewModel.post.region)")
                    .font(.scDream(size: 13))
                    .foregroundStyle(Theme.Color.textTertiary)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
    }

    private var positionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("지원 포지션 선택")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(viewModel.post.positions, id: \.self) { position in
                    SelectableChip(
                        text: position,
                        isSelected: viewModel.selectedPositions.contains(position)
                    ) {
                        viewModel.togglePosition(position)
                    }
                }
            }
        }
    }

    private var techStackSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("보유 기술 스택")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(viewModel.post.techStack, id: \.self) { tech in
                    SelectableChip(
                        text: tech,
                        isSelected: viewModel.selectedTechStack.contains(tech)
                    ) {
                        viewModel.toggleTechStack(tech)
                    }
                }
            }
        }
    }

    private var introductionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 2) {
                Text("자기소개")
                    .font(.scDream(size: 15, weight: .semibold))
                Text("*")
                    .font(.scDream(size: 15, weight: .semibold))
                    .foregroundStyle(.red)
            }

            ZStack(alignment: .topLeading) {
                if viewModel.introduction.isEmpty {
                    Text("본인의 경험과 이 팀에 기여할 수 있는 점을 작성해주세요")
                        .font(.scDream(size: 14.5))
                        .foregroundStyle(Theme.Color.textTertiary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 12)
                        .allowsHitTesting(false)
                }

                TextEditor(text: $viewModel.introduction)
                    .font(.scDream(size: 14.5))
                    .scrollContentBackground(.hidden)
                    .focused($isIntroductionFocused)
                    .padding(6)
                    .onChange(of: viewModel.introduction) {
                        viewModel.clampIntroductionIfNeeded()
                    }
            }
            .frame(height: 160)
            .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))

            Text("\(viewModel.introduction.count) / \(viewModel.introductionLimit)")
                .font(.scDream(size: 12.5))
                .foregroundStyle(Theme.Color.textTertiary)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
    }

    private var portfolioSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("포트폴리오 / GitHub (선택)")
                .font(.scDream(size: 15, weight: .semibold))

            TextField("https://github.com/username", text: $viewModel.portfolioURL)
                .font(.scDream(size: 14.5))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(.URL)
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var submitButton: some View {
        Button {
            Task {
                await viewModel.submit()
                onSubmitted(viewModel.draft)
                dismiss()
            }
        } label: {
            Text(viewModel.isEditing ? "수정 완료" : "지원서 제출")
                .font(.scDream(size: 16, weight: .semibold))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    viewModel.canSubmit ? Theme.Color.brand : Theme.Color.textTertiary.opacity(0.4),
                    in: RoundedRectangle(cornerRadius: Theme.Radius.button)
                )
        }
        .disabled(!viewModel.canSubmit || viewModel.isSubmitting)
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .background(Theme.Color.surface)
    }
}

#Preview {
    NavigationStack {
        ApplyView(post: MockPostRepository.posts[0]) { _ in }
    }
}
