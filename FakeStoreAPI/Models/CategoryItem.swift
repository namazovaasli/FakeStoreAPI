//
//  CategoryItem.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct CategoryListResponse: Codable {
    let data: [CategoryItem]
}

struct CategoryItem: Codable, Identifiable {
    let id: Int
    let name: String
    let description: String
    let parentId: Int?

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name, description, parentId
    }
}
