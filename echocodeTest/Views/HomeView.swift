//
//  HomeView.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

struct HomeView: View {
    @Binding var selectedTab: Int
    @Binding var isTabBarVisible: Bool

    @Environment(PetsViewModel.self) private var petsViewModel
    @Environment(SpeechRecordingViewModel.self) private var speechRecordingViewModel

    var body: some View {
        @Bindable var recordingVM = speechRecordingViewModel

        VStack(alignment: .center) {
            Group {
                if speechRecordingViewModel.isProcessing {
                    ProcessingView()
                } else if speechRecordingViewModel.isRecordingFinished {
                    ResultView()
                } else {
                    TranslatorView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            SelectedPetView(selectedPet: petsViewModel.selectedPet)
                .padding(.bottom, 60)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(BackgroundView())
        .onChange(of: speechRecordingViewModel.isProcessing) { _, _ in
            updateTabBarVisibility()
        }
        .onChange(of: speechRecordingViewModel.isRecordingFinished) { _, _ in
            updateTabBarVisibility()
        }
        .onAppear {
            updateTabBarVisibility()
        }
        .alert("Permissions Required", isPresented: $recordingVM.isPermissionAlertPresented) {
            Button("Cancel", role: .cancel) {}
            Button("Open Settings") {
                if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(settingsURL)
                }
            }
        } message: {
            Text(speechRecordingViewModel.errorMessage ?? "Please enable Microphone and Speech Recognition in Settings.")
        }
    }

    private func updateTabBarVisibility() {
        isTabBarVisible = !speechRecordingViewModel.isProcessing && !speechRecordingViewModel.isRecordingFinished
    }
}

#Preview {
    @Previewable @State var selectedTab = 0
    @Previewable @State var isTabBarVisible = true

    HomeView(selectedTab: $selectedTab, isTabBarVisible: $isTabBarVisible)
        .environment(PetsViewModel())
        .environment(SpeechRecordingViewModel())
}
