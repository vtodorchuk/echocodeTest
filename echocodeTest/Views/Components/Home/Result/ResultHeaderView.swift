//
//  ResultHeaderView.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

struct ResultHeaderView: View {
    @Environment(SpeechRecordingViewModel.self) var speechRecordingViewModel
    
    var body: some View {
        HStack {
            dismissButton()
            Spacer()
            Text("Result")
                .foregroundStyle(.black)
                .font(.largeTitle)
                .fontWeight(.semibold)
            Spacer()
            dismissButton()
                .accessibilityHidden(true)
                .opacity(0)
                .disabled(true)
        }
    }
    
    @ViewBuilder
    func dismissButton() -> some View {
        Button {
            speechRecordingViewModel.reloadRecording()
        } label: {
            Circle()
                .fill(.white)
                .frame(width: 48, height: 48)
                .overlay {
                    Image("dismiss")
                        .resizable()
                        .frame(width: 28, height: 28)
                }
            .accessibilityLabel("Close result")
        }
    }
}

#Preview {
    ResultHeaderView()
        .environment(SpeechRecordingViewModel())
}
