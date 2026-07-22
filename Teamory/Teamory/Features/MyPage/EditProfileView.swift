//
//  EditProfileView.swift
//  Teamory
//

import SwiftUI

struct EditProfileView: View {
    @Environment(ProfileStore.self) private var profileStore
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = EditProfileViewModel(profile: .empty)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                avatarSection
                nicknameSection
                ageSection
                roleSection
                techStackSection
                bioSection
                linkSection
            }
            .padding(20)
        }
        .background(Theme.Color.surface)
        .navigationTitle("프로필 수정")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("완료") {
                    Task {
                        await viewModel.save()
                        viewModel.apply(to: &profileStore.profile)
                        dismiss()
                    }
                }
                .font(.scDream(size: 15, weight: .semibold))
                .disabled(!viewModel.canSave || viewModel.isSubmitting)
            }
        }
        .alert("프로필 이미지", isPresented: $viewModel.showAvatarNotice) {
            Button("확인", role: .cancel) {}
        } message: {
            Text("준비 중인 기능이에요.")
        }
        .alert("역할 추가", isPresented: $viewModel.isAddingRole) {
            TextField("역할 이름", text: $viewModel.newRoleText)
            Button("추가") { viewModel.addCustomRole() }
            Button("취소", role: .cancel) { viewModel.newRoleText = "" }
        }
        .alert("기술 스택 추가", isPresented: $viewModel.isAddingTechStack) {
            TextField("기술 스택 이름", text: $viewModel.newTechStackText)
            Button("추가") { viewModel.addCustomTechStack() }
            Button("취소", role: .cancel) { viewModel.newTechStackText = "" }
        }
        .onAppear {
            viewModel = EditProfileViewModel(profile: profileStore.profile)
        }
    }

    private var avatarSection: some View {
        HStack {
            Spacer()
            VStack(spacing: 10) {
                ZStack(alignment: .bottomTrailing) {
                    Circle()
                        .fill(Theme.Color.brand)
                        .frame(width: 88, height: 88)
                        .overlay(
                            Text(String(viewModel.name.prefix(1)))
                                .font(.scDream(size: 28, weight: .semibold))
                                .foregroundStyle(.white)
                        )

                    Button {
                        viewModel.showAvatarNotice = true
                    } label: {
                        Image(systemName: "camera.fill")
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(width: 30, height: 30)
                            .background(Theme.Color.brand, in: Circle())
                            .overlay(Circle().stroke(Theme.Color.surface, lineWidth: 2))
                    }
                }
            }
            Spacer()
        }
    }

    private var nicknameSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("닉네임")
                .font(.scDream(size: 15, weight: .semibold))

            TextField("닉네임을 입력하세요", text: $viewModel.name)
                .font(.scDream(size: 14.5))
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var ageSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("나이")
                .font(.scDream(size: 15, weight: .semibold))

            Menu {
                Button("입력 안 함") {
                    viewModel.age = nil
                }
                Divider()
                ForEach(viewModel.ageOptions, id: \.self) { age in
                    Button("\(age)세") {
                        viewModel.age = age
                    }
                }
            } label: {
                HStack {
                    Text(viewModel.age.map { "\($0)세" } ?? "입력 안 함")
                        .font(.scDream(size: 15, weight: .medium))
                        .foregroundStyle(.primary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Theme.Color.textTertiary)
                }
                .padding(14)
                .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)

            Text("본인 인증 시 자동으로 입력돼요")
                .font(.scDream(size: 12.5))
                .foregroundStyle(Theme.Color.textTertiary)
        }
    }

    private var roleSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("역할")
                .font(.scDream(size: 15, weight: .semibold))

            FlowLayout(spacing: 8) {
                ForEach(viewModel.roleOptions, id: \.self) { role in
                    SelectableChip(text: role, isSelected: viewModel.selectedRoles.contains(role)) {
                        viewModel.toggleRole(role)
                    }
                }

                ForEach(viewModel.customRoles, id: \.self) { role in
                    RemovableChip(text: role) {
                        viewModel.removeCustomRole(role)
                    }
                }

                AddChipButton {
                    viewModel.isAddingRole = true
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
                    SelectableChip(text: tech, isSelected: viewModel.selectedTechStack.contains(tech)) {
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

    private var bioSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("자기소개")
                .font(.scDream(size: 15, weight: .semibold))

            ZStack(alignment: .topLeading) {
                if viewModel.bio.isEmpty {
                    Text("자신을 소개하는 글을 작성해주세요")
                        .font(.scDream(size: 14.5))
                        .foregroundStyle(Theme.Color.textTertiary)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 12)
                        .allowsHitTesting(false)
                }

                TextEditor(text: $viewModel.bio)
                    .font(.scDream(size: 14.5))
                    .scrollContentBackground(.hidden)
                    .padding(6)
            }
            .frame(height: 140)
            .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
        }
    }

    private var linkSection: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 12) {
                Text("GitHub URL (선택)")
                    .font(.scDream(size: 15, weight: .semibold))

                TextField("", text: $viewModel.githubURL, prompt: Text("https://github.com/username").foregroundStyle(Theme.Color.textTertiary))
                    .font(.scDream(size: 14.5))
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.URL)
                    .padding(14)
                    .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
            }

            VStack(alignment: .leading, spacing: 12) {
                Text("포트폴리오 URL (선택)")
                    .font(.scDream(size: 15, weight: .semibold))

                TextField("", text: $viewModel.portfolioURL, prompt: Text("https://...").foregroundStyle(Theme.Color.textTertiary))
                    .font(.scDream(size: 14.5))
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .keyboardType(.URL)
                    .padding(14)
                    .background(Theme.Color.background, in: RoundedRectangle(cornerRadius: 14))
            }
        }
    }
}

#Preview {
    NavigationStack {
        EditProfileView()
    }
    .environment(ProfileStore())
}
