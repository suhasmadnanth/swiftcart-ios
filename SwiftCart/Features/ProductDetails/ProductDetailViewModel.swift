//
//  ProductDetailViewModel.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 17/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class ProductDetailViewModel {

    private let repository: any ProductRepositoryProtocol

    private(set) var product: Product
    private(set) var isLoading = false
    private(set) var errorMessage: String?

    private var hasLoadedDetails = false

    init(
        product: Product,
        repository: any ProductRepositoryProtocol
    ) {
        self.product = product
        self.repository = repository
    }

    func loadProductDetails() async {
        guard !hasLoadedDetails else { return }
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let details = try await repository.fetchProductDetails(
                id: product.id
            )

            product = details
            hasLoadedDetails = true

        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func retry() async {
        await loadProductDetails()
    }
}

