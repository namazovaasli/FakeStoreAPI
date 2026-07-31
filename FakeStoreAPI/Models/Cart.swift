//
//  Cart.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct CartListResponse: Codable {
    let data: [Cart]
}

struct Cart: Codable, Identifiable {
    let id: Int
    let userId: Int
    let date: String
    let products: [CartProduct]?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, date, products
    }
}

struct CartProduct: Codable, Identifiable {
    var id: Int { productId }
    let productId: Int
    let quantity: Int
}
