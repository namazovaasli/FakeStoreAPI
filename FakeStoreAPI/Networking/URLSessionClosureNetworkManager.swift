//
//  URLSessionClosureNetworkManager.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import Foundation

final class URLSessionClosureNetworkManager: NetworkStrategy, NetworkStrategyClosure {
    let name = "URLSession (closure)"

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    
    func fetchData(
        from url: URL,
        completion: @escaping (Result<Data, NetworkError>) -> Void
    ) {
        let task = session.dataTask(with: url) { data, response, error in
           
            let deliver: (Result<Data, NetworkError>) -> Void = { result in
                DispatchQueue.main.async { completion(result) }
            }

            if let error = error {
                deliver(.failure(.transport(error)))
                return
            }

            guard let http = response as? HTTPURLResponse else {
                deliver(.failure(.noData))
                return
            }
            guard (200..<300).contains(http.statusCode) else {
                deliver(.failure(.httpStatus(http.statusCode)))
                return
            }
            guard let data = data, !data.isEmpty else {
                deliver(.failure(.empty))
                return
            }
            deliver(.success(data))
        }
        task.resume()
    }

   

    func fetchData(from url: URL) async throws -> Data {
        try await withCheckedThrowingContinuation { cont in
            fetchData(from: url) { result in
                switch result {
                case .success(let data): cont.resume(returning: data)
                case .failure(let err):  cont.resume(throwing: err)
                }
            }
        }
    }
}
