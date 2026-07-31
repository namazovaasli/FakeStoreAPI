//
//  Todo.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

struct TodoListResponse: Codable {
    let data: [Todo]
}

struct Todo: Codable, Identifiable {
    let userId: Int
    let id: Int
    let title: String
    let completed: Bool
    let status: String?
    let priority: String?
}
