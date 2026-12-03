//
//  FilmsViewModek.swift
//  NetworkingDemo
//
//  Created by Manazir Ali on 2026-11-25.
//

import SwiftUI
import Observation

@Observable
class FilmsViewModel {
    var state: LoadingState<[MovieDTO]> = .idle
    
    private let networkService: NetworkService
    
    
    // when advance networking requirement come due to scaling
    // then just switch from "networkService: NetworkService = DefaultNetworkService()"
    // to "networkService: NetworkService = AlamoFireNetworkService()" for example, use-case of protocol.
    init(networkService: NetworkService = AlamoFireNetworkService()) {
        self.networkService = networkService
    }
    
    func fetchMovies() async {
        state = .loading
        
        do {
            let movies = try await networkService.fetch(urlString: "https://ghibliapi.vercel.app/films",
                                                        type: [MovieDTO].self)
            state = .loaded(movies)
        } catch{
            state = .error(error.localizedDescription)
        }
    }
}
    

