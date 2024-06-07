//
//  InitialiseWalletChargeReq.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 02.10.2023..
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

struct InitialiseWalletChargeReq: Codable {

    let customer: Customer
    let amount: Decimal
    let currency: String
    let reference: String
    let description: String
    let meta: MetaData

    struct Customer: Codable {
        let firstName: String
        let lastName: String
        let email: String
        let phone: String
        let paymentSource: PaymentSource

        enum CodingKeys: String, CodingKey {
            case firstName = "first_name"
            case lastName = "last_name"
            case email, phone
            case paymentSource = "payment_source"
        }

        struct PaymentSource: Codable {
            let addressLine1: String?
            let addressPostcode: String?
            let gatewayId: String
            let walletType: String?

            enum CodingKeys: String, CodingKey {
                case addressLine1 = "address_line1"
                case addressPostcode = "address_postcode"
                case gatewayId = "gateway_id"
                case walletType = "wallet_type"
            }
        }
    }

    struct MetaData: Codable {
        let storeName: String
        let merchantName: String
        let storeId: String
        let successUrl: String?
        let errorUrl: String?

        enum CodingKeys: String, CodingKey {
            case storeName = "store_name"
            case merchantName = "merchant_name"
            case storeId = "store_id"
            case successUrl = "success_url"
            case errorUrl = "error_url"
        }
    }
}
