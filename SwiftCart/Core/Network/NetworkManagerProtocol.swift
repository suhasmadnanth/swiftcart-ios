//
//  NetworkManagerProtocol.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import Foundation

protocol NetworkManagerProtocol: Sendable {

    func request<T: Decodable & Sendable>(
        endpoint: APIEndpoint,
        responseType: T.Type
    ) async throws -> T
}

