//
//  PetsViewModel.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import Foundation
import Observation

@MainActor
@Observable
final class PetsViewModel {
    var selectedPet: Pets = .dog
    var direction: TranslationDirection = .humanToPet

    func swapDirection() {
        direction.toggle()
    }
}
