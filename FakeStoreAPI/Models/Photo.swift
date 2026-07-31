//
//  Photo.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct PhotoListResponse: Codable {
    let data: [Photo]
}

struct Photo: Codable, Identifiable {
    let id: Int
    let title: String
    let url: String
    let thumbnailUrl: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case title, url, thumbnailUrl
    }
}
