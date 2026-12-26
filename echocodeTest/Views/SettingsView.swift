//
//  SettingsView.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

struct SettingsView: View {
    @Binding var selectedTab: Int
    @Binding var isTabBarVisible: Bool

    private let settingsOptions: [SettingsOption] = SettingsOption.allCases

    var body: some View {
        NavigationStack {
            VStack {
                Text("Settings")
                    .font(.largeTitle)
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)

                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(settingsOptions) { option in
                            if option == .shareApp {
                                ShareLink(item: URL(string: "https://github.com/vtodorchuk/echocodeTest")!) {
                                    settingsRowLabel(title: option.title)
                                }
                            } else {
                                SettingsItem(text: option.title) {
                                    SettingsDetailView(option: option)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(BackgroundView())
        }
        .onAppear {
            isTabBarVisible = true
        }
    }

    @ViewBuilder
    private func settingsRowLabel(title: String) -> some View {
        RoundedRectangle(cornerRadius: 16, style: .continuous)
            .fill(.settingsLink)
            .frame(height: 50)
            .overlay {
                HStack {
                    Text(title).fontWeight(.semibold)
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .foregroundStyle(.black)
                .padding()
            }
    }
}

#Preview {
    @Previewable @State var selectedTab = 1
    @Previewable @State var isTabBarVisible = true

    SettingsView(selectedTab: $selectedTab, isTabBarVisible: $isTabBarVisible)
}
