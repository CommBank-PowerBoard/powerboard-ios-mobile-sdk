//
//  PaymentOption.swift
//  MobileSDK
//
//  Created by Domagoj Grizelj on 26.04.2024..
//

import Foundation

public struct PaymentOption: Codable {
    public let dynamicDataType: String?

    public init(dynamicDataType: String? = nil) {
        self.dynamicDataType = dynamicDataType
    }

    enum CodingKeys: String, CodingKey {
        case dynamicDataType = "dynamic_data_type"
    }
}
