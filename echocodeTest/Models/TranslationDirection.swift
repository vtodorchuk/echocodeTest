//
//  TranslationDirection.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import Foundation

enum TranslationDirection {
    case humanToPet
    case petToHuman

    var sourceLabel: String {
        switch self {
        case .humanToPet: "HUMAN"
        case .petToHuman: "PET"
        }
    }

    var targetLabel: String {
        switch self {
        case .humanToPet: "PET"
        case .petToHuman: "HUMAN"
        }
    }

    mutating func toggle() {
        self = (self == .humanToPet) ? .petToHuman : .humanToPet
    }
}
