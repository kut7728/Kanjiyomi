//
//  Colors.swift
//  Kanjiyomi
//

import SwiftUI
import UIKit

enum KYColor {
    static let background = Color(light: 0xF2F4F6, dark: 0x101114)
    static let card = Color(light: 0xFFFFFF, dark: 0x1D1F24)
    static let primary = Color(light: 0x3182F6, dark: 0x4C94FF)
    static let textPrimary = Color(light: 0x191F28, dark: 0xF2F4F6)
    static let textSecondary = Color(light: 0x8B95A1, dark: 0x9BA4AF)
    static let highlight = primary.opacity(0.28)
    static let highlightBorder = primary
    static let danger = Color(light: 0xF04452, dark: 0xFF5C69)
    static let success = Color(light: 0x03B26C, dark: 0x1FC47F)
    /// Hairline that separates rows inside a card and outlines cards in dark mode, where
    /// the drop shadow no longer reads against the background.
    static let separator = Color(light: 0xE5E8EB, dark: 0x2C2F36)
    /// Toasts stay dark in both appearances so white text on top always reads.
    static let toast = Color(light: 0x191F28, dark: 0x3A3D45)
}

extension Color {
    init(hex: UInt, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }

    /// Resolves per trait collection, so the palette follows the system appearance.
    init(light: UInt, dark: UInt) {
        self.init(uiColor: UIColor { traits in
            UIColor(Color(hex: traits.userInterfaceStyle == .dark ? dark : light))
        })
    }
}
