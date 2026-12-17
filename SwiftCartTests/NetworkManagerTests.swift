//
//  NetworkManagerTests.swift
//  SwiftCartTests
//
//  Created by Suhas Madnanth on 14/12/26.
//

import XCTest
@testable import SwiftCart

final class NetworkManagerTests: XCTestCase {

    func testProductResponseRequest() async throws {

        // Arrange
        let configuration = URLSessionConfiguration.ephemeral

        configuration.protocolClasses = [
            MockURLProtocol.self
        ]

        let session = URLSession(
            configuration: configuration
        )

        let networkManager = NetworkManager(
            session: session
        )

        let endpoint = APIEndpoint(
            path: "/products",
            queryParameters: [
                "limit": "10",
                "skip": "0"
            ]
        )

        // Act
        let response = try await networkManager.request(
            endpoint: endpoint,
            responseType: ProductResponse.self
        )

        // Assert
        XCTAssertEqual(response.products.count, 0)
        XCTAssertEqual(response.total, 0)
        XCTAssertEqual(response.skip, 0)
        XCTAssertEqual(response.limit, 10)
    }
}

