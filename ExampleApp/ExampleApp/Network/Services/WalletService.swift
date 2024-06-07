//
//  WalletService.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 03.10.2023..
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
import MobileSDK

protocol WalletService {

    func initialiseWalletCharge(initializeWalletChargeReq: InitialiseWalletChargeReq) async throws -> String
    func createCardToken(tokeniseCardDetailsReq: TokeniseCardDetailsReq) async throws -> String
    func createIntegrated3DSToken(request: Integrated3DSReq) async throws -> String?
    func createIntegrated3DSVaultToken(request: Integrated3DSVaultReq) async throws -> Integrated3DSRes
    func createVaultToken(request: TokeniseCardDetailsReq) async throws -> String
    func convertCardTokenToVaultToken(request: ConvertToVaultTokenReq) async throws -> String
    func createStandalone3DSToken(request: Standalone3DSReq) async throws -> String?
    func captureCharge(request: CaptureChargeReq) async throws -> ChargeResponse

}

struct WalletServiceImpl: HTTPClient, WalletService {

    func initialiseWalletCharge(initializeWalletChargeReq: InitialiseWalletChargeReq) async throws -> String {
        let response = try await sendRequest(endpoint: WalletEndpoints.initialiseWalletCharge(initialiseWalletChargeReq: initializeWalletChargeReq), responseModel: InitialiseWalletChargeRes.self)
        return response.resource.data.token
    }

    func createCardToken(tokeniseCardDetailsReq: TokeniseCardDetailsReq) async throws -> String {
        let response = try await sendRequest(endpoint: WalletEndpoints.cardToken(tokeniseCardDetailsReq: tokeniseCardDetailsReq), responseModel: CardTokenRes.self)
        return response.resource.data
    }

    func createIntegrated3DSToken(request: Integrated3DSReq) async throws -> String? {
        let response = try await sendRequest(endpoint: WalletEndpoints.integrated3ds(request: request), responseModel: Integrated3DSRes.self)
        return response.resource.data.threeDS.token
    }

    func createIntegrated3DSVaultToken(request: Integrated3DSVaultReq) async throws -> Integrated3DSRes {
            let response = try await sendRequest(endpoint: WalletEndpoints.integrated3dsVault(request: request), responseModel: Integrated3DSRes.self)
            return response
    }

    func createVaultToken(request: TokeniseCardDetailsReq) async throws -> String {
        let response = try await sendRequest(endpoint: WalletEndpoints.vaultToken(request: request), responseModel: VaultTokenRes.self)
        return response.resource.data.token
    }

    func convertCardTokenToVaultToken(request: ConvertToVaultTokenReq) async throws -> String {
        let response = try await sendRequest(endpoint: WalletEndpoints.convertToVaultToken(request: request), responseModel: VaultTokenRes.self)
        return response.resource.data.token
    }

    func createStandalone3DSToken(request: Standalone3DSReq) async throws -> String? {
        let response = try await sendRequest(endpoint: WalletEndpoints.standalone3ds(request: request), responseModel: Integrated3DSRes.self)
        return response.resource.data.threeDS.token
    }

    func captureCharge(request: CaptureChargeReq) async throws -> ChargeResponse {
        let response = try await sendRequest(endpoint: WalletEndpoints.captureCharge(request: request), responseModel: WalletCaptureRes.self)
        return response.resource.data
    }
}
