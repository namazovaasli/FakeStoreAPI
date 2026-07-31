//
//  URLSessionAsyncNetworkManager.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import Foundation

final class URLSessionAsyncNetworkManager: NetworkStrategy {
    let name = "URLSession (async/await)"

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func fetchData(from url: URL) async throws -> Data {
        do {
            let (data, response) = try await session.data(from: url)
            guard let http = response as? HTTPURLResponse else {
                throw NetworkError.noData
            }
            guard (200..<300).contains(http.statusCode) else {
                throw NetworkError.httpStatus(http.statusCode)
            }
            guard !data.isEmpty else {
                throw NetworkError.empty
            }
            return data
        } catch let err as NetworkError {
            throw err
        } catch {
            throw NetworkError.transport(error)
        }
    }
}
