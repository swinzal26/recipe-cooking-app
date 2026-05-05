//
//  ContentView.swift
//  A3
//
//  Created by Zain Bilal on 4/5/26.
//

import SwiftUI

extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xff) / 255,
            green: Double((hex >> 08) & 0xff) / 255,
            blue: Double((hex >> 00) & 0xff) / 255,
            opacity: alpha
        )
    }

    static let chefBackground = Color(hex: 0x1C1C1E)
    static let chefCard = Color(hex: 0x2C2C2E)
    static let chefAccent = Color(hex: 0xF5A623)
    static let chefPill = Color(hex: 0x3A3A3C)
    static let chefPillSelected = Color(hex: 0xF5A623)
    static let chefText = Color(hex: 0xFFFFFF)
    static let chefSubtext = Color(hex: 0xAEAEB2)
}
