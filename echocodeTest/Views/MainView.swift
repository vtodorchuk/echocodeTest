//
//  MainView.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

struct MainView: View {
    @State private var selectedTab = 0
    @State private var isTabBarVisible = true

    var body: some View {
        ZStack(alignment: .bottom) {
            TabView(selection: $selectedTab) {
                HomeView(selectedTab: $selectedTab, isTabBarVisible: $isTabBarVisible)
                    .toolbar(.hidden, for: .tabBar)
                    .tag(0)
                SettingsView(selectedTab: $selectedTab, isTabBarVisible: $isTabBarVisible)
                    .toolbar(.hidden, for: .tabBar)
                    .tag(1)
            }

            if isTabBarVisible {
                TabBarView(selectedTab: $selectedTab)
            }
        }
    }
}

#Preview {
    MainView()
        .environment(PetsViewModel())
        .environment(SpeechRecordingViewModel())
}
