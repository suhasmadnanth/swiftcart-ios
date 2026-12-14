//
//  APIEndpointTests.swift
//  SwiftCartTests
//
//  Created by Suhas Madnanth on 10/12/26.
//

import XCTest
@testable import SwiftCart

final class APIEndpointTests: XCTestCase {

    func testProductEndpointURLRequest() throws {

        // Arrange
        let endpoint = APIEndpoint(
            path: "/products",
            method: .get,
            queryParameters: [
                "limit": "10",
                "skip": "0"
            ]
        )

        // Act
        let request = try endpoint.makeURLRequest()

        // Assert
        XCTAssertEqual(
            request.url?.host,
            "dummyjson.com"
        )

        XCTAssertEqual(
            request.url?.path,
            "/products"
        )

        XCTAssertEqual(
            request.httpMethod,
            "GET"
        )

        let queryItems = URLComponents(
            url: try XCTUnwrap(request.url),
            resolvingAgainstBaseURL: false
        )?.queryItems

        let parameters = Dictionary(
            uniqueKeysWithValues: (queryItems ?? []).map {
                ($0.name, $0.value ?? "")
            }
        )

        XCTAssertEqual(parameters["limit"], "10")
        XCTAssertEqual(parameters["skip"], "0")
    }
}

