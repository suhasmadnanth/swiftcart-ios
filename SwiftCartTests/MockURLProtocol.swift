//
//  MockURLProtocol.swift
//  SwiftCartTests
//
//  Created by Suhas Madnanth on 14/12/26.
//

import Foundation

final class MockURLProtocol: URLProtocol {

    override class func canInit(
        with request: URLRequest
    ) -> Bool {
        true
    }

    override class func canonicalRequest(
        for request: URLRequest
    ) -> URLRequest {
        request
    }

    override func startLoading() {

        let json = """
        {
            "products": [],
            "total": 0,
            "skip": 0,
            "limit": 10
        }
        """

        guard let url = request.url,
              let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: [
                    "Content-Type": "application/json"
                ]
              ) else {

            client?.urlProtocol(
                self,
                didFailWithError: URLError(.badURL)
            )

            return
        }

        client?.urlProtocol(
            self,
            didReceive: response,
            cacheStoragePolicy: .notAllowed
        )

        client?.urlProtocol(
            self,
            didLoad: Data(json.utf8)
        )

        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {
        // No ongoing operation to cancel.
    }
}

