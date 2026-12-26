//
//  SettingsOption.swift
//  echocodeTest
//
//  Created by Vlady Todorchuk on 30.05.2025.
//

import Foundation

enum SettingsOption: String, CaseIterable, Identifiable {
    case rateUs
    case shareApp
    case contactUs
    case restorePurchases
    case privacyPolicy
    case termsOfUse

    var id: String { rawValue }

    var title: String {
        switch self {
        case .rateUs: "Rate Us"
        case .shareApp: "Share App"
        case .contactUs: "Contact Us"
        case .restorePurchases: "Restore Purchases"
        case .privacyPolicy: "Privacy Policy"
        case .termsOfUse: "Terms of Use"
        }
    }

    var detailDescription: String {
        switch self {
        case .rateUs:
            "Enjoying Pet Translator? Your feedback helps us improve voice recognition and add more pet reactions."
        case .shareApp:
            "Share Pet Translator with fellow dog and cat owners."
        case .contactUs:
            "Have questions or feedback? Reach out to our support team anytime."
        case .restorePurchases:
            "Any previously unlocked subscriptions tied to your Apple Account will be restored automatically."
        case .privacyPolicy:
            "Audio is processed strictly for live waveform visualization and speech recognition and is never stored on external servers."
        case .termsOfUse:
            "Pet Translator is designed for entertainment purposes to create fun moments with your pets."
        }
    }
}
