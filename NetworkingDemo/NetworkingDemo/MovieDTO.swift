//
//  MovieDTO.swift
//  NetworkingDemo
//
//  Created by Pubudu Mihiranga on 2026-10-28.
//

import Foundation

struct MovieDTO: Codable, Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let description: String
    let director: String
    let releaseDate: String
    let movieBanner: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case director
        case releaseDate = "release_date"
        case movieBanner = "movie_banner"
    }
}
