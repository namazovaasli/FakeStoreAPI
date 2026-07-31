//
//  AppNotification.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct NotificationListResponse: Codable {
    let data: [AppNotification]
}

struct AppNotification: Codable, Identifiable {
    let id: Int
    let userId: Int
    let type: String
    let message: String
    let isRead: Bool
    let createdAt: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case userId, type, message, isRead, createdAt
    }
}
