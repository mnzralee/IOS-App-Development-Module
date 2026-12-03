//
//  PersistenceService.swift
//  NetworkingDemo
//
//  Created by Manazir Ali on 2026-11-25.
//
import Foundation
import SwiftData

@Model
class FavouriteMovie {
    @Attribute(.unique) var id: String
    var title: String
    var desc: String
    var director: String
    var releaseDate: String
    var movieBanner: String?
    
    init(from movie: MovieDTO) {
        self.id = movie.id
        self.title = movie.title
        self.desc = movie.description
        self.director = movie.director
        self.releaseDate = movie.releaseDate
        self.movieBanner = movie.movieBanner
    }
}

struct PersistenceService {
    static func toggle(movie: MovieDTO, favourites: [FavouriteMovie], context: ModelContext) {
        if let existing = favourites.first(where: { $0.id == movie.id }) {
            context.delete(existing)
        } else {
            context.insert(FavouriteMovie(from: movie))
        }
        try? context.save()
    }
}
