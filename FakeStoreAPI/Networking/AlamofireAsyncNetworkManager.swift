//
//  AlamofireAsyncNetworkManager.swift
//  FakeStoreAPI
//
//  Created by Əsli Namazova on 31.07.26.
//

import Foundation
import Alamofire

final class AlamofireAsyncNetworkManager: NetworkStrategy {
    let name = "Alamofire (async/await)"

    private let session: Session

    init(session: Session = .default) {
        self.session = session
    }

    func fetchData(from url: URL) async throws -> Data {
        
        do {
            let response = await session
                .request(url, method: .get)
                .validate()
                .serializingData()
                .response

            switch response.result {
            case .success(let data):
                guard !data.isEmpty else { throw NetworkError.empty }
                return data
            case .failure(let afError):
                if let code = response.response?.statusCode {
                    throw NetworkError.httpStatus(code)
                }
                throw NetworkError.transport(afError)
            }
        } catch let err as NetworkError {
            throw err
        } catch {
            throw NetworkError.transport(error)
        }
    }
}
