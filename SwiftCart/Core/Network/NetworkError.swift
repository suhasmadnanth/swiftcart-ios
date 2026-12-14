//
//  NetworkError.swift
//  SwiftCart
//
//  Created by Suhas Madnanth on 10/12/26.
//

import Foundation

enum NetworkError: Error, LocalizedError, Sendable {

    case invalidURL
    case invalidResponse
    case httpError(statusCode: Int)
    case decodingFailed(message: String)

    var errorDescription: String? {

        switch self {

        case .invalidURL:
            return "The API URL is invalid."

        case .invalidResponse:
            return "The server returned an invalid response."

        case .httpError(let statusCode):
            return "HTTP request failed with status code: \(statusCode)"

        case .decodingFailed(let message):
            return "Unable to decode the response: \(message)"
        }
    }
}

