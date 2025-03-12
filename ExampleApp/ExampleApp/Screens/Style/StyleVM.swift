//
//  StyleVM.swift
//  ExampleApp
//
//  Copyright © 2024 Paydock Ltd.
//  Created by Domagoj Grizelj on 19.07.2023..
//

import Foundation
import SwiftUI
import MobileSDK

class StyleVM: ObservableObject {
    
    @Environment(\.colorScheme) var colorScheme
    
    // MARK: - Dependencies
    
    private let mobileSDK: MobileSDK
    
    // MARK: - Properties
    
    @Published var primaryColorHex = "FFCC00" { didSet { primaryColor = Color(hex: primaryColorHex) }}
    @Published var onPrimaryColorHex = "1E1E1E" { didSet { onPrimaryColor = Color(hex: onPrimaryColorHex) }}
    @Published var textColorHex = "1E1E1E" { didSet { textColor = Color(hex: textColorHex) }}
    @Published var successColorHex = "036328" { didSet { successColor = Color(hex: successColorHex) }}
    @Published var errorColorHex = "AF1908" { didSet { errorColor = Color(hex: errorColorHex) }}
    @Published var backgroundColorHex = "FFFFFF" { didSet { backgroundColor = Color(hex: backgroundColorHex) }}
    @Published var borderColorHex = "49454F" { didSet { borderColor = Color(hex: borderColorHex) }}
    @Published var placeholderColorHex = "49454F" { didSet { placeholderColor = Color(hex: placeholderColorHex) }}
    
    lazy var primaryColor = Color(red: 1.0, green: 0.8, blue: 0.0) {
        didSet {
            guard primaryColor != oldValue else { return }
            primaryColorHex = primaryColor.toHex() ?? ""
        }
    }
    lazy var onPrimaryColor = Color(red: 0.12, green: 0.12, blue: 0.12)  {
        didSet {
            guard onPrimaryColor != oldValue else { return }
            onPrimaryColorHex = onPrimaryColor.toHex() ?? ""
        }
    }
    lazy var textColor = Color(red: 0.12, green: 0.12, blue: 0.12) {
        didSet {
            guard textColor != oldValue else { return }
            textColorHex = textColor.toHex() ?? ""
        }
    }
    lazy var successColor = Color(red: 0.01, green: 0.39, blue: 0.16) {
        didSet {
            guard successColor != oldValue else { return }
            successColorHex = successColor.toHex() ?? ""
        }
    }
    lazy var errorColor = Color(red: 0.69, green: 0.10, blue: 0.03) {
        didSet {
            guard errorColor != oldValue else { return }
            errorColorHex = errorColor.toHex() ?? ""
        }
    }
    lazy var backgroundColor = Color.white {
        didSet {
            guard backgroundColor != oldValue else { return }
            backgroundColorHex = backgroundColor.toHex() ?? ""
        }
    }
    lazy var borderColor = Color(red: 0.29, green: 0.27, blue: 0.31) {
        didSet {
            guard borderColor != oldValue else { return }
            borderColorHex = borderColor.toHex() ?? ""
        }
    }
    lazy var placeholderColor = Color(red: 0.29, green: 0.27, blue: 0.31) {
        didSet {
            guard placeholderColor != oldValue else { return }
            placeholderColorHex = placeholderColor.toHex() ?? ""
        }
    }

    @Published var fontName = "FFF-AcidGrotesk-Normal"

    @Published var buttonCornerRadius = "4"
    @Published var textFieldCornerRadius = "4"
    @Published var borderWidth = "1"
    @Published var spacing = "16"

    let allFontNames =  UIFont.familyNames.flatMap { UIFont.fontNames(forFamilyName: $0) }

    var savedLightThemeColors = Colors(
        primary: Color(red: 1.0, green: 0.8, blue: 0.0),
        onPrimary: Color(red: 0.12, green: 0.12, blue: 0.12),
        text: Color(red: 0.12, green: 0.12, blue: 0.12),
        success: Color(red: 0.01, green: 0.39, blue: 0.16),
        error: Color(red: 0.69, green: 0.10, blue: 0.03),
        background: .white,
        border: Color(red: 0.29, green: 0.27, blue: 0.31),
        placeholder: Color(red: 0.29, green: 0.27, blue: 0.31))

    var savedDarkThemeColors = Colors(
        primary: Color(red: 1.0, green: 0.8, blue: 0.0),
        onPrimary: Color(red: 0.12, green: 0.12, blue: 0.12),
        text: .white,
        success: Color(red: 0.0, green: 0.52, blue: 0.21),
        error: Color(red: 1.00, green: 0.54, blue: 0.51),
        background: Color(red: 0.12, green: 0.12, blue: 0.12),
        border: Color(red: 0.90, green: 0.88, blue: 0.91),
        placeholder: Color(red: 0.90, green: 0.88, blue: 0.91))

    var isDarkModeEnabled: Bool { UITraitCollection.current.userInterfaceStyle == .dark }

    // MARK: - Initialisation

    init(mobileSDK: MobileSDK = MobileSDK.shared) {
        self.mobileSDK = mobileSDK
    }

    private func initialiseMobileSDK() {
        let colors = Colors(
            primary: primaryColor,
            onPrimary: onPrimaryColor,
            text: textColor,
            success: successColor,
            error: errorColor,
            background: backgroundColor,
            border: borderColor,
            placeholder: placeholderColor)

        if isDarkModeEnabled {
            savedDarkThemeColors = colors
        } else {
            savedLightThemeColors = colors
        }

        let dimensions = Dimensions(
            buttonCornerRadius: Double(buttonCornerRadius) ?? 4,
            textFieldCornerRadius: Double(textFieldCornerRadius) ?? 4,
            borderWidth: Double(borderWidth) ?? 1,
            spacing: Double(spacing) ?? 16)

        let theme = {
            if isDarkModeEnabled {
                return Theme(darkThemeColors: colors, dimensions: dimensions, fontName: self.fontName)
            } else {
                return Theme(lighThemeColorst: colors, dimensions: dimensions, fontName: self.fontName)
            }
        }()

        let config = {
            switch ProjectEnvironment.shared.environment {
            case .production: return MobileSDKConfig(environment: .production, theme: theme)
            case .preProduction: return MobileSDKConfig(environment: .preProduction, theme: theme)
            case .staging: return MobileSDKConfig(environment: .staging, theme: theme)
            }
        }()

        mobileSDK.configureMobileSDK(config: config)
    }

    func saveStyle() {
        initialiseMobileSDK()
    }

    func colorSchemeChangedTo(_ colorScheme: ColorScheme) {
        switch colorScheme {
        case .light:
            primaryColor = savedLightThemeColors.primary
            onPrimaryColor = savedLightThemeColors.onPrimary
            textColor = savedLightThemeColors.text
            successColor = savedLightThemeColors.success
            errorColor = savedLightThemeColors.error
            backgroundColor = savedLightThemeColors.background
            borderColor = savedLightThemeColors.border
            placeholderColor = savedLightThemeColors.placeholder

        case .dark:
            primaryColor = savedDarkThemeColors.primary
            onPrimaryColor = savedDarkThemeColors.onPrimary
            textColor = savedDarkThemeColors.text
            successColor = savedDarkThemeColors.success
            errorColor = savedDarkThemeColors.error
            backgroundColor = savedDarkThemeColors.background
            borderColor = savedDarkThemeColors.border
            placeholderColor = savedDarkThemeColors.placeholder

        @unknown default: break
        }
    }
}
