//
//  ProductResponse.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import Foundation

struct ProductResponse: Decodable, Sendable {

    let products: [Product]
    let total: Int
    let skip: Int
    let limit: Int
}

