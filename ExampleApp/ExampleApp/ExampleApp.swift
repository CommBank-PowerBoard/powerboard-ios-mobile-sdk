//
//  ExampleApp.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 05.07.2023..
//

import SwiftUI
import MobileSDK

@main
struct ExampleApp: App {

    init() {
        setupMobileSDK()
    }

    var body: some Scene {
        WindowGroup {
            MainView()
        }
    }

    private func setupMobileSDK() {
        var config: MobileSDKConfig
        switch ProjectEnvironment.shared.environment {
        case .production: config = MobileSDKConfig(environment: .production, publicKey: ProjectEnvironment.shared.getPublicKey())
        case .preProduction: config = MobileSDKConfig(environment: .preProduction, publicKey: ProjectEnvironment.shared.getPublicKey())
        case .staging: config = MobileSDKConfig(environment: .staging, publicKey: ProjectEnvironment.shared.getPublicKey())
        }

        MobileSDK.shared.configureMobileSDK(config: config)
    }
}
