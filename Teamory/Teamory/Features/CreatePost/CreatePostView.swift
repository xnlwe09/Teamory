//
//  CreatePostView.swift
//  Teamory
//

import SwiftUI

struct CreatePostView: View {
    @State private var viewModel = CreatePostViewModel()
    @Environment(\.dismiss) private var dismiss

    let onPosted: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    titleSection
                    categorySection
                    positionSection
                    techStackSection
                    teamSizeSection
                    descriptionSection
                }
                .padding(20)
            }
            .background(Theme.Color.surface)
            .navigationTitle("모집글 작성")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("게시") {
                        Task {
                            await viewModel.post()
                            onPosted()
                            dismiss()
                        }
                    }
                    .font(.scDream(size: 15, weight: .semibold))
                    .disabled(!viewModel.canPost || viewModel.isSubmitting)
                }
            }
        }
    }

    private var titleSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("모집 제목")
                .font(.scDream(size: 15, weight: .semibold))

            TextField("팀원 모집 제목을 입력하세요", text: $viewModel.title)
                .font(.scDream(size: 14.5))
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var categorySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("카테고리")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(viewModel.categoryOptions) { category in
                    SelectableChip(
                        text: category.rawValue,
                        isSelected: viewModel.selectedCategory == category
                    ) {
                        viewModel.selectedCategory = category
                    }
                }
            }
        }
    }

    private var positionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("모집 포지션")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(viewModel.positionOptions, id: \.self) { position in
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
            Text("기술 스택")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(viewModel.techStackOptions, id: \.self) { tech in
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

    private var teamSizeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("팀 규모")
                .font(.scDream(size: 15, weight: .semibold))

            HStack(spacing: 10) {
                memberCountField(title: "최소", value: viewModel.minMembers) { viewModel.setMinMembers($0) }
                memberCountField(title: "최대", value: viewModel.maxMembers) { viewModel.setMaxMembers($0) }
            }
        }
    }

    private func memberCountField(title: String, value: Int, onSelect: @escaping (Int) -> Void) -> some View {
        Menu {
            ForEach(viewModel.memberCountRange, id: \.self) { count in
                Button("\(count)명") {
                    onSelect(count)
                }
            }
        } label: {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.scDream(size: 12.5))
                    .foregroundStyle(Theme.Color.textTertiary)

                HStack {
                    Text("\(value)명")
                        .font(.scDream(size: 15, weight: .medium))
                        .foregroundStyle(.primary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Theme.Color.textTertiary)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity)
            .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(.plain)
    }

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("소개글")
                .font(.scDream(size: 15, weight: .semibold))

            ZStack(alignment: .topLeading) {
                if viewModel.description.isEmpty {
                    Text("팀 소개와 모집 내용을 작성해주세요")
                        .font(.scDream(size: 14.5))
                        .foregroundStyle(Theme.Color.textTertiary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 12)
                        .allowsHitTesting(false)
                }

                TextEditor(text: $viewModel.description)
                    .font(.scDream(size: 14.5))
                    .scrollContentBackground(.hidden)
                    .padding(6)
            }
            .frame(height: 160)
            .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }
}

#Preview {
    CreatePostView {}
}
