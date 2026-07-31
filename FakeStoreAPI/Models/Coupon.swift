//
//  Coupon.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct CouponListResponse: Codable {
    let data: [Coupon]
}

struct Coupon: Codable, Identifiable {
    let id: Int
    let code: String
    let discountType: String
    let discountValue: Double
    let minOrderAmount: Double?
    let expiryDate: String
    let status: String
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case code, discountType, discountValue, minOrderAmount, expiryDate, status, createdAt
    }
}
