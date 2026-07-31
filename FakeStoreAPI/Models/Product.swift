//
//  Product.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct ProductListResponse: Codable {
    let data: [Product]
}

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let isNew: Bool?
    let oldPrice: String?
    let price: Double
    let discountedPrice: Double?
    let description: String
    let category: String
    let type: String?
    let stock: Int?
    let brand: String?
    let size: [String]?
    let image: String
    let rating: Double?     

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title, isNew, oldPrice, price, discountedPrice
        case description, category, type, stock, brand, size, image, rating
    }
}
