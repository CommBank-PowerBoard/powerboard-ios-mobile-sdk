//
//  Integrated3DSVaultReq.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 03.01.2024..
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

struct Integrated3DSVaultReq: Codable {

    let amount: String
    let currency: String
    let customer: Customer
    let _3ds: _3DS

    enum CodingKeys: String, CodingKey {
        case amount = "amount"
        case currency = "currency"
        case _3ds = "_3ds"
        case customer = "customer"
    }

    struct Customer: Codable {
        let paymentSource: PaymentSource

        enum CodingKeys: String, CodingKey {
            case paymentSource = "payment_source"
        }

        struct PaymentSource: Codable {
            let vaultToken: String
            let gayewayId: String

            enum CodingKeys: String, CodingKey {
                case vaultToken = "vault_token"
                case gayewayId = "gateway_id"
            }
        }
    }

    struct _3DS: Codable {
        let browserDetails: BrowserDetails

        enum CodingKeys: String, CodingKey {
            case browserDetails = "browser_details"
        }

        struct BrowserDetails: Codable {
            let colorDepth = "24"
            let javaEnabled = "true"
            let language = "en-US"
            let name = "chrome"
            let screenHeight = "640"
            let screenWidth = "480"
            let timeZone = "273"

            enum CodingKeys: String, CodingKey {
                case colorDepth = "color_depth"
                case javaEnabled = "java_enabled"
                case language = "language"
                case name = "name"
                case screenHeight = "screen_height"
                case screenWidth = "screen_width"
                case timeZone = "time_zone"

            }
        }
    }
}
