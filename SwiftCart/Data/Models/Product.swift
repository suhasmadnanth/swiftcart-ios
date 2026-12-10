//
//  Product.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import Foundation

struct Product: Decodable, Identifiable, Sendable {

    let id: Int
    let title: String
    let description: String
    let category: String
    let price: Double
    let discountPercentage: Double
    let rating: Double
    let stock: Int
    let brand: String?
    let thumbnail: URL
    let images: [URL]
}

