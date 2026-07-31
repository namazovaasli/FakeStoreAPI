//
//   Endpoint.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation


enum EndpointKind: String, CaseIterable {
    case users
    case wishlists
    case products
    case categories
    case reviews
    case amazonproducts
    case walmartproducts
    case orders
    case carts
    case payments
    case coupons
    case posts
    case comments
    case photos
    case todos
    case notifications

   
    var path: String { rawValue }

   
    var displayName: String {
        switch self {
        case .users:            return "Users"
        case .wishlists:        return "Wishlists"
        case .products:         return "Products"
        case .categories:       return "Categories"
        case .reviews:          return "Reviews"
        case .amazonproducts:   return "Amazon Products"
        case .walmartproducts:  return "Walmart Products"
        case .orders:           return "Orders"
        case .carts:            return "Carts"
        case .payments:         return "Payments"
        case .coupons:          return "Coupons"
        case .posts:            return "Posts"
        case .comments:         return "Comments"
        case .photos:           return "Photos"
        case .todos:            return "Todos"
        case .notifications:    return "Notifications"
        }
    }

   
    var summary: String {
        switch self {
        case .users:            return "User accounts with profiles, companies and roles"
        case .wishlists:        return "User wishlists with saved products"
        case .products:         return "Product catalog with categories and inventory"
        case .categories:       return "Product category hierarchy and organization"
        case .reviews:          return "Product reviews with ratings and comments"
        case .amazonproducts:   return "Amazon-style products with detailed listings"
        case .walmartproducts:  return "Walmart-style products with pricing and availability"
        case .orders:           return "Order management with status tracking"
        case .carts:            return "Shopping cart data with item management"
        case .payments:         return "Payment transactions with status and methods"
        case .coupons:          return "Discount codes with conditions and expiry"
        case .posts:            return "Blog posts and content management"
        case .comments:         return "User comments on posts with threaded replies"
        case .photos:           return "Photo gallery with captions and metadata"
        case .todos:            return "Task management with priorities and status"
        case .notifications:    return "User notifications for orders and promotions"
        }
    }

   
    var hasImagePreview: Bool {
        switch self {
        case .products, .amazonproducts, .walmartproducts, .photos:
            return true
        default:
            return false
        }
    }
}


enum APIConfig {
    
    static let baseURL = "https://fakestoreapi.noksha.dev/api"

    static func url(for kind: EndpointKind) -> URL? {
        URL(string: "\(baseURL)/\(kind.path)")
    }
}
