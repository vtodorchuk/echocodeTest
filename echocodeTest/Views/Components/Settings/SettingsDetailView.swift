//
//  SettingsDetailView.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

struct SettingsDetailView: View {
    let option: SettingsOption

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 160)
                .shadow(radius: 4)
                .overlay {
                    Text(option.detailDescription)
                        .font(.body)
                        .foregroundStyle(.black)
                        .padding(20)
                }

            Spacer()
        }
        .padding()
        .navigationTitle(option.title)
        .toolbarTitleDisplayMode(.inline)
        .background(BackgroundView())
    }
}

#Preview {
    NavigationStack {
        SettingsDetailView(option: .privacyPolicy)
    }
}
