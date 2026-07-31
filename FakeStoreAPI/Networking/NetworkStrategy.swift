//
//  NetworkStrategy.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import Foundation


protocol NetworkStrategy {
    var name: String { get }
    func fetchData(from url: URL) async throws -> Data
}


protocol NetworkStrategyClosure: NetworkStrategy {
    func fetchData(
        from url: URL,
        completion: @escaping (Result<Data, NetworkError>) -> Void
    )
}


enum NetworkError: LocalizedError {
    case invalidURL
    case noData
    case decodingFailed(String)
    case httpStatus(Int)
    case transport(Error)
    case empty

    var errorDescription: String? {
        switch self {
        case .invalidURL:           return "The endpoint URL is invalid."
        case .noData:               return "The server returned no data."
        case .decodingFailed(let s): return "Could not decode the response: \(s)"
        case .httpStatus(let code): return "Server returned HTTP \(code)."
        case .transport(let e):     return e.localizedDescription
        case .empty:                return "The response body was empty."
        }
    }
}



enum JSONHelper {
    static let decoder: JSONDecoder = {
        let d = JSONDecoder()
        return d
    }()

    
    static func prettyPrint(_ data: Data) -> String {
        do {
            let obj = try JSONSerialization.jsonObject(
                with: data, options: [.fragmentsAllowed]
            )
            let pretty = try JSONSerialization.data(
                withJSONObject: obj, options: [.prettyPrinted, .sortedKeys]
            )
            return String(data: pretty, encoding: .utf8) ?? "(no body)"
        } catch {
           
            return String(data: data, encoding: .utf8) ?? "(binary body, \(data.count) bytes)"
        }
    }
}
