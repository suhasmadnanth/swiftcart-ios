//
//  SwiftCartApp.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import SwiftUI

@main
struct SwiftCartApp: App {

    @State private var container = AppContainer()

    var body: some Scene {
            WindowGroup {
                ProductListView(
                    viewModel: container.makeProductListViewModel(),
                    makeDetailViewModel: { product in
                        container.makeProductDetailViewModel(
                            product: product
                        )
                    }
                )
            }
    }
}
