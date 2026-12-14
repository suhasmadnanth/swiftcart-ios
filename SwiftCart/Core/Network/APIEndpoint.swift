//
//  APIEndpoint.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import Foundation

enum HTTPMethod: String, Sendable {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}

struct APIEndpoint: Sendable {

    let path: String
    let method: HTTPMethod
    let queryParameters: [String: String]
    let headers: [String: String]
    let body: Data?

    init(
        path: String,
        method: HTTPMethod = .get,
        queryParameters: [String: String] = [:],
        headers: [String: String] = [:],
        body: Data? = nil
    ) {
        self.path = path
        self.method = method
        self.queryParameters = queryParameters
        self.headers = headers
        self.body = body
    }

    func makeURLRequest(
        baseURL: String = "https://dummyjson.com"
    ) throws -> URLRequest {

        guard var components = URLComponents(
            string: baseURL
        ) else {
            throw NetworkError.invalidURL
        }

        components.path += path.hasPrefix("/")
            ? path
            : "/\(path)"

        if !queryParameters.isEmpty {
            components.queryItems = queryParameters.map {
                URLQueryItem(name: $0.key, value: $0.value)
            }
        }

        guard let url = components.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)

        request.httpMethod = method.rawValue
        request.httpBody = body

        headers.forEach { key, value in
            request.setValue(
                value,
                forHTTPHeaderField: key
            )
        }

        return request
    }
}

