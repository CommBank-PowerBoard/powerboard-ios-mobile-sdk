//
//  Integrated3DSRes.swift
//  ExampleApp
//
//  Created by Domagoj Grizelj on 28.11.2023..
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

struct Integrated3DSRes: Codable {
    let status: Int
    let resource: Resource

    var authStatus: AuthStatus? {
        return AuthStatus(rawValue: resource.data.status )
    }

    struct Resource: Codable {
        let type: String
        let data: Data3DS
    }

    enum CodingKeys: String, CodingKey {
        case status
        case resource
    }

    enum AuthStatus: String, Codable {
        case notSupported = "authentication_not_supported"
        case pending = "pre_authentication_pending"
    }

    struct Data3DS: Codable {
        let threeDS: ThreeDS
        let status: String

        enum CodingKeys: String, CodingKey {
            case threeDS = "_3ds"
            case status
        }

        struct ThreeDS: Codable {
            let token: String?
            let id: String?
        }
    }
}
