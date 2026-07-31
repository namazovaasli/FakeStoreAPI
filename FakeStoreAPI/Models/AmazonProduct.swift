//
//  AmazonProduct.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct AmazonProductListResponse: Codable {
    let data: [AmazonProduct]
}

struct AmazonProduct: Codable, Identifiable {
    let id: Int
    let title: String
    let price: Double
    let description: String
    let category: String
    let image: String
    let rating: AmazonRating
}

struct AmazonRating: Codable {
    let rate: Double
    let count: Int
}
