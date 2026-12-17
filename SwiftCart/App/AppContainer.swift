//
//  AppContainer.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 14/12/26.
//

import Foundation

@MainActor
final class AppContainer {

    let networkManager: any NetworkManagerProtocol
    let productRepository: any ProductRepositoryProtocol

    init() {

        let networkManager = NetworkManager()

        self.networkManager = networkManager

        self.productRepository = ProductRepository(
            networkManager: networkManager
        )
    }

    func makeProductListViewModel() -> ProductListViewModel {
        ProductListViewModel(
            repository: productRepository
        )
    }
    
    func makeProductDetailViewModel(
            product: Product
        ) -> ProductDetailViewModel {
            ProductDetailViewModel(
                product: product,
                repository: productRepository
            )
    }
}

