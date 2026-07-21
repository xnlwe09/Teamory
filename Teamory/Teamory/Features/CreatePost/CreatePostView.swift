//
//  CreatePostView.swift
//  Teamory
//

import SwiftUI

struct CreatePostView: View {
    @State private var viewModel = CreatePostViewModel()
    @Environment(\.dismiss) private var dismiss
    @State private var isMinCustomInput = false
    @State private var isMaxCustomInput = false
    @State private var minMembersText = ""
    @State private var maxMembersText = ""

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
            .alert("포지션 추가", isPresented: $viewModel.isAddingPosition) {
                TextField("포지션 이름", text: $viewModel.newPositionText)
                Button("추가") { viewModel.addCustomPosition() }
                Button("취소", role: .cancel) { viewModel.newPositionText = "" }
            }
            .alert("기술 스택 추가", isPresented: $viewModel.isAddingTechStack) {
                TextField("기술 스택 이름", text: $viewModel.newTechStackText)
                Button("추가") { viewModel.addCustomTechStack() }
                Button("취소", role: .cancel) { viewModel.newTechStackText = "" }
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

                ForEach(viewModel.customPositions, id: \.self) { position in
                    RemovableChip(text: position) {
                        viewModel.removeCustomPosition(position)
                    }
                }

                AddChipButton {
                    viewModel.isAddingPosition = true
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

                ForEach(viewModel.customTechStack, id: \.self) { tech in
                    RemovableChip(text: tech) {
                        viewModel.removeCustomTechStack(tech)
                    }
                }

                AddChipButton {
                    viewModel.isAddingTechStack = true
                }
            }
        }
    }

    private var teamSizeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("팀 규모")
                .font(.scDream(size: 15, weight: .semibold))

            HStack(spacing: 10) {
                memberCountField(
                    title: "최소",
                    value: Binding(get: { viewModel.minMembers }, set: { viewModel.setMinMembers($0) }),
                    isCustomInput: $isMinCustomInput,
                    customText: $minMembersText
                )
                memberCountField(
                    title: "최대",
                    value: Binding(get: { viewModel.maxMembers }, set: { viewModel.setMaxMembers($0) }),
                    isCustomInput: $isMaxCustomInput,
                    customText: $maxMembersText
                )
            }
        }
    }

    private func memberCountField(title: String, value: Binding<Int>, isCustomInput: Binding<Bool>, customText: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.scDream(size: 12.5))
                .foregroundStyle(Theme.Color.textTertiary)

            if isCustomInput.wrappedValue {
                HStack {
                    TextField("직접 입력", text: customText)
                        .font(.scDream(size: 15, weight: .medium))
                        .keyboardType(.numberPad)
                        .onChange(of: customText.wrappedValue) { _, newValue in
                            if let number = Int(newValue) {
                                value.wrappedValue = number
                            }
                        }
                    Text("명")
                        .font(.scDream(size: 15, weight: .medium))
                        .foregroundStyle(.primary)
                    Spacer()
                    Button {
                        isCustomInput.wrappedValue = false
                    } label: {
                        Image(systemName: "chevron.down")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Theme.Color.textTertiary)
                    }
                }
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
            } else {
                Menu {
                    ForEach(viewModel.dropdownMemberRange, id: \.self) { count in
                        Button("\(count)명") {
                            value.wrappedValue = count
                        }
                    }
                    Divider()
                    Button("직접 입력") {
                        customText.wrappedValue = ""
                        isCustomInput.wrappedValue = true
                    }
                } label: {
                    HStack {
                        Text("\(value.wrappedValue)명")
                            .font(.scDream(size: 15, weight: .medium))
                            .foregroundStyle(.primary)
                        Spacer()
                        Image(systemName: "chevron.down")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Theme.Color.textTertiary)
                    }
                    .padding(14)
                    .frame(maxWidth: .infinity)
                    .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
            }
        }
        .frame(maxWidth: .infinity)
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
