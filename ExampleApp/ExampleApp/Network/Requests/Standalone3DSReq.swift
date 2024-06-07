//
//  Integrated3DSTokenReq.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 27.11.2023..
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

struct Standalone3DSReq: Codable {
    let amount: String
    let currency: String
    let reference: String
    let customer: Customer
    let data: Data

    enum CodingKeys: String, CodingKey {
        case amount, currency, reference, customer
        case data = "_3ds"
    }

    struct Customer: Codable {
        let paymentSource: PaymentSource

        enum CodingKeys: String, CodingKey {
            case paymentSource = "payment_source"
        }

        struct PaymentSource: Codable {
            let token: String

            enum CodingKeys: String, CodingKey {
                case token = "vault_token"
            }
        }
    }

    struct Data: Codable {
        let service_id: String
        let authentication: Authentication

        struct Authentication: Codable {
            let type: String
            let date: String
            let version: String
            let customer: Customer

            enum CodingKeys: String, CodingKey {
                case type, date, version, customer
            }

            struct Customer: Codable {
                let created: String
                let updated: String
                let credsUpdated: String
                let suspicious: Bool
                let source: Source

                enum CodingKeys: String, CodingKey {
                    case created = "created_at"
                    case updated = "updated_at"
                    case credsUpdated = "credentials_updated_at"
                    case suspicious = "suspicious"
                    case source = "payment_source"
                }

                struct Source: Codable {
                    let created: String
                    let attempts: [String]
                    let cardType: String

                    enum CodingKeys: String, CodingKey {
                        case created = "created_at"
                        case attempts = "add_attempts"
                        case cardType = "card_type"
                    }
                }
            }
        }
    }
}
