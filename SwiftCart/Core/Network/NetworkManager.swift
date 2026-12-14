//
//  NetworkManager.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import Foundation

actor NetworkManager: NetworkManagerProtocol {

    private let session: URLSession
    private let decoder = JSONDecoder()

    init(
        session: URLSession = .shared,
    ) {
        self.session = session
    }

    func request<T: Decodable & Sendable>(
        endpoint: APIEndpoint,
        responseType: T.Type
    ) async throws -> T {

        let request = try endpoint.makeURLRequest()

        let (data, response) = try await session.data(
            for: request
        )

        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }

        guard (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.httpError(
                statusCode: httpResponse.statusCode
            )
        }

        do {
            return try decoder.decode(
                responseType,
                from: data
            )
        } catch {
            throw NetworkError.decodingFailed(
                message: error.localizedDescription
            )
        }
    }
}
