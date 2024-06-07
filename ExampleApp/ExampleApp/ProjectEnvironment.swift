//
//  Environment.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 10.07.2023..
//  Copyright © 2024 Paydock Ltd.
//
//  Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation
//  files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy,
//  modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom
//  the Software is furnished to do so, subject to the following conditions:
//
//  The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
//
//  THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE
//  WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
//  IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
//  WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE
//  OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
//

import Foundation

struct ProjectEnvironment {

    static let shared = ProjectEnvironment()

    enum Keys {
        static let configuration = "CONFIGURATION"
        static let secretKey = "SECRET_KEY"
        static let publicKey = "PUBLIC_KEY"
        static let applePayGatewayId = "APPLE_PAY_GATEWAY_ID"
        static let payPalGatewayId = "PAY_PAL_GATEWAY_ID"
        static let integrated3dsGatewayId = "INTEGRATED_3DS_GATEWAY_ID"
        static let afterpayGatewayId = "AFTERPAY_GATEWAY_ID"
        static let mastercardServiceId = "MASTERCARD_SERVICE_ID"
    }

    private static let infoDictionary: [String: Any] = {
        guard let dict = Bundle.main.infoDictionary else {
            fatalError(".plist fire not found!")
        }
        return dict
    }()

    /// Main environment variable. Needs to be set externally to the correct value from the main app/extension target upon launch.
    /// Defaults to .sandbox if not set explicitly
    private(set) var environment: Environment = .staging

    enum Environment: String, CaseIterable {
        case production, preProduction, staging
    }

    init() {
        guard let currentConfiguration = Self.infoDictionary[Keys.configuration] as? String else {
            fatalError("Configuration key not found in .plist!")
        }

        if currentConfiguration == "Debug (Production)" || currentConfiguration == "Release (Production)" {
            self.environment = .production
        } else if currentConfiguration == "Debug (PreProduction)" || currentConfiguration == "Release (PreProduction)" {
            self.environment = .preProduction
        } else if currentConfiguration == "Debug (Staging)" || currentConfiguration == "Release (Staging)" {
            self.environment = .staging
        }
    }

    func getEnvironmentEndpoint() -> String {
        switch environment {
        case .production: return "api.powerboard.commbank.com.au"
        case .preProduction: return "api.preproduction.powerboard.commbank.com.au"
        case .staging: return "api.staging.powerboard.commbank.com.au"
        }
    }

    func getSecretKey() -> String {
        guard let secretKey = Self.infoDictionary[Keys.secretKey] as? String else {
            fatalError("Secret key not found in .plist!")
        }
        return secretKey
    }

    func getPublicKey() -> String {
        guard let publicKey = Self.infoDictionary[Keys.publicKey] as? String else {
            fatalError("Public key not found in .plist!")
        }
        return publicKey
    }

    func getApplePayGatewayId() -> String? {
        guard let gatewayId = Self.infoDictionary[Keys.applePayGatewayId] as? String else {
            print("Apple Pay gateway ID not found in .plist!")
            return nil
        }
        return gatewayId
    }

    func getPayPalGatewayId() -> String? {
        guard let gatewayId = Self.infoDictionary[Keys.payPalGatewayId] as? String else {
            print("PayPal gateway ID not found in .plist!")
            return nil
        }
        return gatewayId
    }

    func getIntegrated3dsGatewayId() -> String? {
        guard let gatewayId = Self.infoDictionary[Keys.integrated3dsGatewayId] as? String else {
            print("Integrated 3DS gateway ID not found in .plist!")
            return nil
        }
        return gatewayId
    }

    func getAfterPayGatewayId() -> String? {
        guard let gatewayId = Self.infoDictionary[Keys.afterpayGatewayId] as? String else {
            print("AfterPay gateway ID not found in .plist!")
            return nil
        }
        return gatewayId
    }

    func getMastercardServiceId() -> String? {
        guard let serviceId = Self.infoDictionary[Keys.mastercardServiceId] as? String else {
            print("Mastercard service ID not found in .plist!")
            return nil
        }
        return serviceId
    }

    func getSslPublicKeyHash() -> String {
        switch environment {
        case .production: return "IyTwS67ZnIKzBQmXJoZfiF7bMaLPnqX6mY6vSYCv2Ns="
        case .preProduction: return "qYFbu+dE4nuevdBEEpuPZ5zY6j5tCrqp7hD75XQxitU="
        case .staging: return "Dc4yfwpXlifANUEh9SEbXkURulKVVAO2ZbkTsl1LBjc="
        }
    }
}
