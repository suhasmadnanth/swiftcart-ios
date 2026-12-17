//
//  ProductRepositoryProtocol.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 14/12/26.
//

import Foundation

protocol ProductRepositoryProtocol: Sendable {

    func fetchProducts(
        limit: Int,
        skip: Int
    ) async throws -> ProductResponse

    func fetchProductDetails(
        id: Int
    ) async throws -> Product
}
