//
//  NetworkService.swift
//  NetworkingDemo
//
//  Created by Manazir Ali on 2026-11-25.
//

import Foundation

protocol NetworkService: Sendable {
    func fetch<T: Codable>(urlString: String, type: T.Type) async throws -> T
}

struct DefaultNetworkService: NetworkService {
    func fetch<T: Codable>(urlString: String, type: T.Type) async throws -> T {
        guard let url = URL(string: urlString) else {
            throw NetworkErrors.invaliedURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        do {
            let (data, urlResponse) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = urlResponse as? HTTPURLResponse,
                    (200...299).contains(httpResponse.statusCode) else {
                throw NetworkErrors.invalidResponse
            }
            
            return try JSONDecoder().decode(type, from: data)
            
        } catch let error as DecodingError {
            throw NetworkErrors.decodingError
            
        } catch {
            throw NetworkErrors.unknown
            
        }
    }
}

struct AlamoFireNetworkService: NetworkService {
    func fetch<T: Codable>(urlString: String, type: T.Type) async throws -> T {
        guard let url = URL(string: urlString) else {
            throw NetworkErrors.invaliedURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        do {
            let (data, urlResponse) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = urlResponse as? HTTPURLResponse,
                    (200...299).contains(httpResponse.statusCode) else {
                throw NetworkErrors.invalidResponse
            }
            
            return try JSONDecoder().decode(type, from: data)
            
        } catch let error as DecodingError {
            throw NetworkErrors.decodingError
            
        } catch {
            throw NetworkErrors.unknown
            
        }
    }
}
