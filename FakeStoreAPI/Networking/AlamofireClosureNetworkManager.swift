//
//  AlamofireClosureNetworkManager.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import Foundation
import Alamofire

final class AlamofireClosureNetworkManager: NetworkStrategy, NetworkStrategyClosure {
    let name = "Alamofire (closure)"

    private let session: Session

    init(session: Session = .default) {
        self.session = session
    }

    
    func fetchData(
        from url: URL,
        completion: @escaping (Result<Data, NetworkError>) -> Void
    ) {
        session.request(url, method: .get)
            .validate(statusCode: 200..<300)
            .responseData { response in
               
                let deliver: (Result<Data, NetworkError>) -> Void = { result in
                    DispatchQueue.main.async { completion(result) }
                }

                switch response.result {
                case .success(let data):
                    guard !data.isEmpty else {
                        deliver(.failure(.empty))
                        return
                    }
                    deliver(.success(data))

                case .failure(let afError):
                    if let code = response.response?.statusCode {
                        deliver(.failure(.httpStatus(code)))
                    } else {
                        deliver(.failure(.transport(afError)))
                    }
                }
            }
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
