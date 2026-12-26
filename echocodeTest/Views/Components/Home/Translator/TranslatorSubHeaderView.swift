//
//  TranslatorSubHeaderView.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

struct TranslatorSubHeaderView: View {
    @Environment(PetsViewModel.self) private var petsViewModel

    var body: some View {
        HStack(alignment: .center) {
            Spacer()
            Text(petsViewModel.direction.sourceLabel)
                .fontWeight(.semibold)
                .frame(width: 72)
            Spacer()
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    petsViewModel.swapDirection()
                }
            } label: {
                Image("arrow.swap.horizontal")
                    .resizable()
                    .frame(width: 24, height: 24)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Swap translation direction")
            Spacer()
            Text(petsViewModel.direction.targetLabel)
                .fontWeight(.semibold)
                .frame(width: 72)
            Spacer()
        }
        .foregroundStyle(.black)
    }
}

#Preview {
    TranslatorSubHeaderView()
        .environment(PetsViewModel())
}
