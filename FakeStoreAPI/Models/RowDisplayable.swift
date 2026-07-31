//
//  RowDisplayable.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 27.07.26.
//

import Foundation

protocol RowDisplayable {
   
    var rowTitle: String { get }
    
    var rowSubtitle: String { get }
    
    var rowImageURLString: String? { get }
}



extension User: RowDisplayable {
    var rowTitle: String { name }
    var rowSubtitle: String { "@\(username) • \(email) • \(role) (\(status))" }
    var rowImageURLString: String? { nil }
}

extension Wishlist: RowDisplayable {
    var rowTitle: String { "Wishlist #\(id)" }
    var rowSubtitle: String { "User \(userId) • \(productIds.count) product(s): \(productIds.map(String.init).joined(separator: ", "))" }
    var rowImageURLString: String? { nil }
}

extension Product: RowDisplayable {
    var rowTitle: String { title }
    var rowSubtitle: String {
        var parts = ["\(category) / \(type ?? "-")", "$\(price)"]
        if let old = oldPrice { parts.append("was $\(old)") }
        if let stock { parts.append("stock: \(stock)") }
        return parts.joined(separator: " • ")
    }
    var rowImageURLString: String? { image }
}

extension CategoryItem: RowDisplayable {
    var rowTitle: String { name }
    var rowSubtitle: String { description }
    var rowImageURLString: String? { nil }
}

extension Review: RowDisplayable {
    var rowTitle: String { String(repeating: "★", count: rating) + String(repeating: "☆", count: max(0, 5 - rating)) }
    var rowSubtitle: String { "User \(userId) on product \(productId): \(comment)" }
    var rowImageURLString: String? { nil }
}

extension AmazonProduct: RowDisplayable {
    var rowTitle: String { title }
    var rowSubtitle: String { "\(category) • $\(price) • ★\(rating.rate) (\(rating.count))" }
    var rowImageURLString: String? { image }
}

extension WalmartProduct: RowDisplayable {
    var rowTitle: String { title }
    var rowSubtitle: String { "\(brand ?? "-") • \(category ?? "-") • $\(price)" }
    var rowImageURLString: String? { image }
}

extension Order: RowDisplayable {
    var rowTitle: String { "Order #\(id) — \(status)" }
    var rowSubtitle: String {
        let itemNames = items.map { "\($0.name) ×\($0.quantity)" }.joined(separator: ", ")
        return "User \(userId) • Total: $\(totalAmount) • \(itemNames)"
    }
    var rowImageURLString: String? { nil }
}

extension Cart: RowDisplayable {
    var rowTitle: String { "Cart #\(id)" }
    var rowSubtitle: String { "User \(userId) • \(products?.count ?? 0) item(s) • \(date)" }
    var rowImageURLString: String? { nil }
}

extension Payment: RowDisplayable {
    var rowTitle: String { "\(method) — \(status)" }
    var rowSubtitle: String { "$\(amount) • Order #\(orderId) • \(transactionId)" }
    var rowImageURLString: String? { nil }
}

extension Coupon: RowDisplayable {
    var rowTitle: String { code }
    var rowSubtitle: String { "\(discountType): \(discountValue) • min $\(minOrderAmount ?? 0) • \(status) • expires \(expiryDate)" }
    var rowImageURLString: String? { nil }
}

extension Post: RowDisplayable {
    var rowTitle: String { title }
    var rowSubtitle: String { body }
    var rowImageURLString: String? { nil }
}

extension Comment: RowDisplayable {
    var rowTitle: String { name }
    var rowSubtitle: String { "\(email)\n\(body)" }
    var rowImageURLString: String? { nil }
}

extension Photo: RowDisplayable {
    var rowTitle: String { title }
    var rowSubtitle: String { url }
    var rowImageURLString: String? { thumbnailUrl }
}

extension Todo: RowDisplayable {
    var rowTitle: String { title }
    var rowSubtitle: String { "\(status ?? (completed ? "Done" : "Pending")) • priority: \(priority ?? "-")" }
    var rowImageURLString: String? { nil }
}

extension AppNotification: RowDisplayable {
    var rowTitle: String { "\(type)\(isRead ? "" : "  🔵")" }
    var rowSubtitle: String { message }
    var rowImageURLString: String? { nil }
}
