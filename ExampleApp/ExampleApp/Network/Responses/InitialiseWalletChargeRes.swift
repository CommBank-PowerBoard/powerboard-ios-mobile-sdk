//
//  InitialiseWalletChargeRes.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 03.10.2023..
//

import Foundation

struct InitialiseWalletChargeRes: Codable {

    let status: Int
    let error: ErrorRes?
    let resource: Resource

    struct Resource: Codable {
        let type: String
        let data: WalletData

        struct WalletData: Codable {
            let token: String
        }
    }

}
