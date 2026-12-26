//
//  TabbedItems.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import Foundation

enum TabbedItems: Int, CaseIterable, Identifiable {
    case translator = 0
    case clicker = 1

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .translator: "Translator"
        case .clicker: "Clicker"
        }
    }

    var iconName: String {
        switch self {
        case .translator: "messages"
        case .clicker: "gear"
        }
    }
}
