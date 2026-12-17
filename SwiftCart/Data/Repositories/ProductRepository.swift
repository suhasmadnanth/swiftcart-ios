//
//  ProductRepository.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 14/12/26.
//

import Foundation

final class ProductRepository: ProductRepositoryProtocol {

    private let networkManager: any NetworkManagerProtocol

    init(networkManager: any NetworkManagerProtocol) {
        self.networkManager = networkManager
    }

    func fetchProducts(
        limit: Int,
        skip: Int
    ) async throws -> ProductResponse {

        let endpoint = APIEndpoint(
            path: "/products",
            method: .get,
            queryParameters: [
                "limit": String(limit),
                "skip": String(skip)
            ]
        )

        return try await networkManager.request(
            endpoint: endpoint,
            responseType: ProductResponse.self
        )
    }

    func fetchProductDetails(
        id: Int
    ) async throws -> Product {

        let endpoint = APIEndpoint(
            path: "/products/\(id)",
            method: .get
        )

        return try await networkManager.request(
            endpoint: endpoint,
            responseType: Product.self
        )
    }
}
