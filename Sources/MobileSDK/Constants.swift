//
//  Constants.swift
//  MobileSDK
//
//  Created by Domagoj Grizelj on 10.07.2023..
//

import Foundation
import CorePayments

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

    static var payPalCallbackHost: String {
        return "powerboard.commbank.com.au"
    }

    static var clientSdkVersion: String {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production: return "v1.116.4"
        case .preProduction: return "v1.116.4"
        case .staging: return "v1.116.3-beta"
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
    
    static var payPalVaultEnvironment: CorePayments.Environment {
        guard let environment = MobileSDK.shared.config?.environment else {
            fatalError("Missing configuration!")
        }

        switch environment {
        case .production: return CorePayments.Environment.live
        case .preProduction, .staging: return CorePayments.Environment.sandbox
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
        case .production: return "ANeVqeyziLbTX8TPdQWbFGVb9VXpDDIMvYuDIwORdKU="
        case .preProduction: return "qKd2CMivb7/p4pfHpSEgnTBLlC0DapGIg5deIqBmmSM="
        case .staging: return "R52wq7mz8B99wah+Vj5xtnS4GHWuCZBOP3aP+GjEOpU="
        }
    }
}
