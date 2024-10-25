//
//  VaultTokenRes.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 29.11.2023..
//

import Foundation

struct VaultTokenRes: Codable {
    let status: Int
    let resource: Resource

    struct Resource: Codable {
        let type: String
        let data: VaultData
    }
    
    struct VaultData: Codable {
        let vaultToken: String
    }
}
