//
//  NetworkErrors.swift
//  NetworkingDemo
//
//  Created by Manazir Ali on 2026-11-25.
//

import Foundation

enum NetworkErrors: LocalizedError {
    case invaliedURL
    case invalidResponse
    case decodingError
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invaliedURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid Response"
        case .decodingError:
            return "Decoding Error"
        case .unknown:
            return "Network Error"
        }
    }
}
