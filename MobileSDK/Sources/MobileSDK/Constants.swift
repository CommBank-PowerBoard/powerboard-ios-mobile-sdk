//
//  Constants.swift
//  MobileSDK
//
//  Copyright © 2024 Paydock Ltd.
//  Created by Domagoj Grizelj on 10.07.2023..
//

import Foundation

struct Constants {

    static var baseURL: String {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production: return "api.powerboard.commbank.com.au"
        case .preProduction: return "api.preproduction.powerboard.commbank.com.au"
        case .staging: return "api.staging.powerboard.commbank.com.au"
        }
    }

    static var clientSdkUrlString: String {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production: return "https://widget.powerboard.commbank.com.au/sdk/\(clientSdkVersion)/widget.umd.min.js"
        case .preProduction: return "https://widget.preproduction.powerboard.commbank.com.au/sdk/\(clientSdkVersion)/widget.umd.min.js"
        case .staging: return "https://widget.staging.powerboard.commbank.com.au/sdk/\(clientSdkVersion)/widget.umd.min.js"
        }
    }

    static var publicKey: String {
        guard let config = MobileSDK.shared.config else {
            fatalError("Missing configuration!")
        }

        return config.publicKey
    }

    static var payPalCallbackHost: String {
        return "powerboard-mobile.sdk"
    }

    static var clientSdkVersion: String {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production, .preProduction, .staging: return "v1.106.11-beta"
        }
    }

    static var clientSdkEnvironment: String {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production: return "production_cba"
        case .preProduction: return "preproduction_cba"
        case .staging: return "staging_cba"
        }
    }

    static var clientSdkType: String {
        return "cba"
    }

    static var sslPublicKeyHash: String {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production: return "IyTwS67ZnIKzBQmXJoZfiF7bMaLPnqX6mY6vSYCv2Ns="
        case .preProduction: return "qYFbu+dE4nuevdBEEpuPZ5zY6j5tCrqp7hD75XQxitU="
        case .staging: return "Dc4yfwpXlifANUEh9SEbXkURulKVVAO2ZbkTsl1LBjc="
        }
    }
}
