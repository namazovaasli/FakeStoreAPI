//
//  Comment.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct CommentListResponse: Codable {
    let data: [Comment]
}

struct Comment: Codable, Identifiable {
    let postId: Int
    let id: Int
    let name: String
    let email: String
    let body: String
}
