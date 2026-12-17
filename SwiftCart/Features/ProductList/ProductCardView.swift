//
//  ProductCardView.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 17/12/26.
//

import SwiftUI

struct ProductCardView: View {
    let product: Product

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            // Product image
            AsyncImage(url: product.thumbnail) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .frame(height: 140)

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity)
                        .frame(height: 140)

                case .failure:
                    Image(systemName: "photo")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 140)

                @unknown default:
                    EmptyView()
                }
            }

            // Product title
            Text(product.title)
                .font(.headline)
                .lineLimit(2)
                .foregroundStyle(.primary)

            // Product category
            Text(product.category)
                .font(.caption)
                .foregroundStyle(.secondary)

            // Price and rating
            HStack {
                Text("$\(product.price, specifier: "%.2f")")
                    .font(.headline)
                    .foregroundStyle(.primary)

                Spacer()

                Label(
                    String(format: "%.1f", product.rating),
                    systemImage: "star.fill"
                )
                .font(.caption)
                .foregroundStyle(.orange)
            }
        }
        .padding(10)
        .background(Color(uiColor: .secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
