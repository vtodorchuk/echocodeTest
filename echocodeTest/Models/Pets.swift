//
//  Pets.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import SwiftUI

enum Pets: String, CaseIterable, Identifiable {
    case cat
    case dog

    var id: String { rawValue }

    var backgroundColor: Color {
        switch self {
        case .dog: .lightGreen
        case .cat: .lightBlue
        }
    }
}
