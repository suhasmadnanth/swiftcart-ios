//
//  ProductDecodingTests.swift
//  SwiftCartTests
//
//  Created by Suhas Madnanth on 10/12/26.
//

import XCTest
@testable import SwiftCart

final class ProductDecodingTests: XCTestCase {

    func testProductResponseDecoding() throws {

        let json = """
        {
            "products": [
                {
                    "id": 1,
                    "title": "Test Product",
                    "description": "Sample description",
                    "category": "beauty",
                    "price": 99.99,
                    "discountPercentage": 10.0,
                    "rating": 4.5,
                    "stock": 20,
                    "brand": "Test Brand",
                    "thumbnail": "https://example.com/image.jpg",
                    "images": [
                        "https://example.com/image.jpg"
                    ]
                }
            ],
            "total": 100,
            "skip": 0,
            "limit": 10
        }
        """

        let data = Data(json.utf8)

        let decoder = JSONDecoder()

        let response = try decoder.decode(
            ProductResponse.self,
            from: data
        )

        XCTAssertEqual(response.products.count, 1)
        XCTAssertEqual(response.total, 100)
        XCTAssertEqual(response.skip, 0)
        XCTAssertEqual(response.limit, 10)

        let product = try XCTUnwrap(
            response.products.first
        )

        XCTAssertEqual(product.id, 1)
        XCTAssertEqual(product.title, "Test Product")
        XCTAssertEqual(product.price, 99.99)
        XCTAssertEqual(product.brand, "Test Brand")
        XCTAssertEqual(product.images.count, 1)
    }
}
