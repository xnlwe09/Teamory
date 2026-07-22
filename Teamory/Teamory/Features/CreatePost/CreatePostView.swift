//
//  CreatePostView.swift
//  Teamory
//

import SwiftUI

struct CreatePostView: View {
    @State private var viewModel: CreatePostViewModel
    @Environment(\.dismiss) private var dismiss
    @Environment(PostStore.self) private var postStore
    @State private var isMinCustomInput = false
    @State private var isMaxCustomInput = false
    @State private var minMembersText = ""
    @State private var maxMembersText = ""
    @State private var isMinAgeCustomInput = false
    @State private var isMaxAgeCustomInput = false
    @State private var minAgeText = ""
    @State private var maxAgeText = ""

    let onPosted: () -> Void

    init(existingPost: RecruitmentPost? = nil, onPosted: @escaping () -> Void = {}) {
        if let existingPost {
            _viewModel = State(initialValue: CreatePostViewModel(editing: existingPost))
        } else {
            _viewModel = State(initialValue: CreatePostViewModel())
        }
        self.onPosted = onPosted
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                titleSection
                categorySection
                positionSection
                techStackSection
                teamSizeSection
                ageRangeSection
                deadlineSection
                activityTypeSection
                regionSection
                descriptionSection
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle(viewModel.isEditing ? "모집글 수정" : "모집글 작성")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(viewModel.isEditing ? "완료" : "게시") {
                    Task {
                        viewModel.isSubmitting = true
                        let post = viewModel.buildPost()
                        if viewModel.isEditing {
                            await postStore.update(post)
                        } else {
                            await postStore.add(post)
                        }
                        viewModel.isSubmitting = false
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

    private var ageRangeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("지원 가능 나이")
                .font(.scDream(size: 15, weight: .semibold))

            HStack(spacing: 10) {
                ageField(title: "최소", value: $viewModel.minAge, isCustomInput: $isMinAgeCustomInput, customText: $minAgeText)
                ageField(title: "최대", value: $viewModel.maxAge, isCustomInput: $isMaxAgeCustomInput, customText: $maxAgeText)
            }
        }
    }

    private func ageField(title: String, value: Binding<Int?>, isCustomInput: Binding<Bool>, customText: Binding<String>) -> some View {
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
                            value.wrappedValue = Int(newValue)
                        }
                    Text("세")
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
                    Button("제한없음") {
                        value.wrappedValue = nil
                    }
                    Divider()
                    Button("직접 입력") {
                        customText.wrappedValue = ""
                        isCustomInput.wrappedValue = true
                    }
                    ForEach(viewModel.ageOptions, id: \.self) { age in
                        Button("\(age)세") {
                            value.wrappedValue = age
                        }
                    }
                } label: {
                    HStack {
                        Text(value.wrappedValue.map { "\($0)세" } ?? "제한없음")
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

    private var deadlineSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("모집 마감일")
                .font(.scDream(size: 15, weight: .semibold))

            DatePicker(
                "모집 마감일",
                selection: $viewModel.deadlineDate,
                in: Date()...,
                displayedComponents: .date
            )
            .labelsHidden()
            .datePickerStyle(.compact)
            .environment(\.locale, Locale(identifier: "ko_KR"))
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(14)
            .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var activityTypeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("활동 방식")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(ActivityType.allCases, id: \.self) { type in
                    SelectableChip(
                        text: type.rawValue,
                        isSelected: viewModel.activityType == type
                    ) {
                        viewModel.activityType = type
                    }
                }
            }
        }
    }

    private var regionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("지역 (선택)")
                .font(.scDream(size: 15, weight: .semibold))

            TextField("예: 서울", text: $viewModel.region)
                .font(.scDream(size: 14.5))
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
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
    NavigationStack {
        CreatePostView {}
    }
    .environment(PostStore())
}
