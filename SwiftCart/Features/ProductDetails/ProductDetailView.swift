//
//  ProductDetailView.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 17/12/26.
//

import SwiftUI

struct ProductDetailView: View {

    @State private var viewModel: ProductDetailViewModel

    init(viewModel: ProductDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                productImage

                productInformation

                if viewModel.isLoading {
                    ProgressView("Loading product details...")
                        .frame(maxWidth: .infinity)
                }

                if let errorMessage = viewModel.errorMessage {
                    errorView(errorMessage)
                }
            }
            .padding()
        }
        .navigationTitle("Product Details")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadProductDetails()
        }
    }

    // MARK: - Product Image

    private var productImage: some View {
        AsyncImage(url: viewModel.product.thumbnail) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)

            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)

            case .failure:
                Image(systemName: "photo")
                    .font(.largeTitle)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .frame(height: 280)

            @unknown default:
                EmptyView()
            }
        }
    }

    // MARK: - Product Information

    private var productInformation: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text(viewModel.product.category.uppercased())
                .font(.caption)
                .foregroundStyle(.secondary)

            Text(viewModel.product.title)
                .font(.title2)
                .fontWeight(.bold)

            HStack {
                Text("$\(viewModel.product.price, specifier: "%.2f")")
                    .font(.title)
                    .fontWeight(.bold)

                Spacer()

                Label(
                    String(format: "%.1f", viewModel.product.rating),
                    systemImage: "star.fill"
                )
                .foregroundStyle(.orange)
            }

            Divider()

            Text("Description")
                .font(.headline)

            Text(viewModel.product.description)
                .font(.body)
                .foregroundStyle(.secondary)

            Divider()

            HStack {
                Text("Brand")
                    .foregroundStyle(.secondary)

                Spacer()

                Text(viewModel.product.brand ?? "Not available")
                    .fontWeight(.medium)
            }

            HStack {
                Text("Available Stock")
                    .foregroundStyle(.secondary)

                Spacer()

                Text("\(viewModel.product.stock)")
                    .fontWeight(.medium)
            }

            if viewModel.product.stock > 0 {
                Label("In Stock", systemImage: "checkmark.circle.fill")
                    .foregroundStyle(.green)
            } else {
                Label("Out of Stock", systemImage: "xmark.circle.fill")
                    .foregroundStyle(.red)
            }
        }
    }

    // MARK: - Error View

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 8) {
            Text("Unable to load latest product details")
                .font(.headline)

            Text(message)
                .font(.caption)
                .foregroundStyle(.secondary)

            Button("Retry") {
                Task {
                    await viewModel.retry()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}
