//
//  Theme.swift
//  MobileSDK
//
//  Copyright © 2024 Paydock Ltd.
//  Created by Domagoj Grizelj on 31.08.2023..
//

import Foundation
import SwiftUI

public struct Theme {

    private(set) var lightThemeColors: Colors
    private(set) var darkThemeColors: Colors
    private(set) var dimensions: Dimensions
    private(set) var fontName: String
    
    public init(
        lighThemeColorst: Colors =
        Colors(
            primary: Color(red: 1.0, green: 0.8, blue: 0.0),
            onPrimary: Color(red: 0.12, green: 0.12, blue: 0.12),
            text: Color(red: 0.12, green: 0.12, blue: 0.12),
            success: Color(red: 0.01, green: 0.39, blue: 0.16),
            error: Color(red: 0.69, green: 0.10, blue: 0.03),
            background: .white,
            border: Color(red: 0.29, green: 0.27, blue: 0.31),
            placeholder: Color(red: 0.29, green: 0.27, blue: 0.31)),

        darkThemeColors: Colors =
        Colors(
            primary: Color(red: 1.0, green: 0.8, blue: 0.0),
            onPrimary: Color(red: 0.12, green: 0.12, blue: 0.12),
            text: .white,
            success: Color(red: 0.0, green: 0.52, blue: 0.21),
            error: Color(red: 1.00, green: 0.54, blue: 0.51),
            background: .black,
            border: Color(red: 0.90, green: 0.88, blue: 0.91),
            placeholder: Color(red: 0.90, green: 0.88, blue: 0.91)),

        dimensions: Dimensions = Dimensions(buttonCornerRadius: 4, textFieldCornerRadius: 4, borderWidth: 1),
        fontName: String = "FFF-AcidGrotesk-Normal") {
            self.lightThemeColors = lighThemeColorst
            self.darkThemeColors = darkThemeColors
            self.dimensions = dimensions
            self.fontName = fontName
        }
}
