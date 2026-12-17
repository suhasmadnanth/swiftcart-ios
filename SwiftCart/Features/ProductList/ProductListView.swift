//
//  ProductListView.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 17/12/26.
//

import SwiftUI

struct ProductListView: View {
    
    @State private var viewModel: ProductListViewModel
    
    private let makeDetailViewModel:
            (Product) -> ProductDetailViewModel
    
    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    init(
            viewModel: ProductListViewModel,
            makeDetailViewModel: @escaping
                (Product) -> ProductDetailViewModel
        ) {
            _viewModel = State(initialValue: viewModel)
            self.makeDetailViewModel = makeDetailViewModel
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.products.isEmpty {
                    loadingView
                } else if let errorMessage = viewModel.errorMessage,
                          viewModel.products.isEmpty {
                    errorView(errorMessage)
                } else {
                    productGrid
                }
            }
            .navigationTitle("SwiftCart")
            .task {
                await viewModel.loadInitialProducts()
            }
        }
    }
    
    // MARK: - Product Grid
    
    private var productGrid: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                
                ForEach(viewModel.products) { product in
                    NavigationLink {
                        ProductDetailView(
                            viewModel: makeDetailViewModel(product)
                        )
                    } label: {
                        ProductCardView(product: product)
                    }
                    .buttonStyle(.plain)
                    .onAppear {
                        if product.id == viewModel.products.last?.id {
                            Task {
                                await viewModel.loadMoreProducts()
                            }
                        }
                    }
                }
                
                if viewModel.isLoadingMore {
                    ProgressView()
                        .gridCellColumns(2)
                        .padding()
                }
                
                if let errorMessage = viewModel.errorMessage {
                    VStack(spacing: 8) {
                        Text(errorMessage)
                            .font(.caption)
                            .foregroundStyle(.red)
                        
                        Button("Retry") {
                            Task {
                                await viewModel.retry()
                            }
                        }
                    }
                    .gridCellColumns(2)
                    .padding()
                }
            }
            .padding()
        }
        .refreshable {
            // Refresh behaviour can be added in a later refinement.
            await viewModel.loadInitialProducts()
        }
    }
    
    // MARK: - Loading State
    
    private var loadingView: some View {
        ProgressView("Loading products...")
    }
    
    // MARK: - Error State
    
    private func errorView(_ message: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundStyle(.orange)
            
            Text("Unable to load products")
            
            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            
            Button("Retry") {
                Task {
                    await viewModel.retry()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
