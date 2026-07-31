//
//  WalmartProduct.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct WalmartProductListResponse: Codable {
    let data: [WalmartProduct]
}

struct WalmartProduct: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String?
    let oldPrice: Double?
    let price: Double
    let brand: String?
    let image: String
    let isNew: Bool?
    let category: String?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title
        case description = "des"
        case oldPrice, price, brand, image, isNew, category
    }
}
