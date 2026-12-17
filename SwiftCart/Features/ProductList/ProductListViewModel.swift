//
//  ProductListViewModel.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 14/12/26.
//

import Foundation

@MainActor
@Observable
final class ProductListViewModel {

    private let repository: any ProductRepositoryProtocol

    private(set) var products: [Product] = []
    private(set) var isLoading = false
    private(set) var isLoadingMore = false
    private(set) var errorMessage: String?

    private let pageSize = 10

    private var totalProducts = 0
    private var currentSkip = 0

    private var hasLoadedInitialPage = false
    private var paginationTask: Task<Void, Never>?

    var hasMoreProducts: Bool {
        products.count < totalProducts
    }

    init(repository: any ProductRepositoryProtocol) {
        self.repository = repository
    }

    func loadInitialProducts() async {

        guard !hasLoadedInitialPage else { return }
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            let response = try await repository.fetchProducts(
                limit: pageSize,
                skip: 0
            )

            products = response.products
            totalProducts = response.total
            currentSkip = response.skip + response.products.count

            hasLoadedInitialPage = true

        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadMoreProducts() async {

        guard hasLoadedInitialPage else { return }
        guard hasMoreProducts else { return }
        guard !isLoadingMore else { return }

        isLoadingMore = true
        errorMessage = nil

        defer {
            isLoadingMore = false
        }

        do {
            let response = try await repository.fetchProducts(
                limit: pageSize,
                skip: currentSkip
            )

            let existingIDs = Set(products.map(\.id))

            let newProducts = response.products.filter {
                !existingIDs.contains($0.id)
            }

            products.append(contentsOf: newProducts)

            totalProducts = response.total
            currentSkip = response.skip + response.products.count

        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func retry() async {
        if hasLoadedInitialPage {
            await loadMoreProducts()
        } else {
            await loadInitialProducts()
        }
    }
}

