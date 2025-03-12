//
//  Appearance.swift
//  MobileSDK
//
//  Copyright © 2024 Paydock Ltd.
//  Created by Domagoj Grizelj on 04.09.2023..
//

import Foundation
import SwiftUI

/// An object containing visual configuration for whole SDK.
struct Appearance {
    
    var lightThemeColors = Colors(
        primary: Color(red: 1.0, green: 0.8, blue: 0.0),
        onPrimary: Color(red: 0.12, green: 0.12, blue: 0.12),
        text: Color(red: 0.12, green: 0.12, blue: 0.12),
        success: Color(red: 0.01, green: 0.39, blue: 0.16),
        error: Color(red: 0.69, green: 0.10, blue: 0.03),
        background: .white,
        border: Color(red: 0.29, green: 0.27, blue: 0.31),
        placeholder: Color(red: 0.29, green: 0.27, blue: 0.31))
    
    var darkThemeColors = Colors(
        primary: Color(red: 1.0, green: 0.8, blue: 0.0),
        onPrimary: Color(red: 0.12, green: 0.12, blue: 0.12),
        text: .white,
        success: Color(red: 0.0, green: 0.52, blue: 0.21),
        error: Color(red: 1.00, green: 0.54, blue: 0.51),
        background: Color(red: 0.12, green: 0.12, blue: 0.12),
        border: Color(red: 0.90, green: 0.88, blue: 0.91),
        placeholder: Color(red: 0.90, green: 0.88, blue: 0.91))

    var dimensions = Dimensions()

    var fontName: String = "FFF-AcidGrotesk-Normal"
}

// MARK: - Appearance + shared

extension Appearance {
    static var shared: Appearance = .init()
}
