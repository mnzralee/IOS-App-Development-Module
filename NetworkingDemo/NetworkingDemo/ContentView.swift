//
//  ContentView.swift
//  NetworkingDemo
//
//  Created by Pubudu Mihiranga on 2026-10-28.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @State private var viewModel = FilmsViewModel()
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \FavouriteMovie.title) private var favouriteMovies: [FavouriteMovie]
    
        
    var body: some View {
        
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle:
                    Text("No Films Yet")
                case .loading:
                    ProgressView()

                case .loaded(let movies):
                    List {
                        ForEach(movies) { movie in
                            let isFavourite = favouriteMovies.contains { $0.id == movie.id }
                            
                            VStack(alignment: .leading) {
                                HStack {
                                    Text(movie.title)
                                        .font(.title)
                                    Spacer()
                                    Button {
                                        PersistenceService.toggle(
                                            movie: movie,
                                            favourites: favouriteMovies,
                                            context: modelContext
                                        )
                                    } label: {
                                        Image(systemName: isFavourite ? "heart.fill" : "heart")
                                            .foregroundStyle(isFavourite ? .red : .primary)
                                    }
                                    .buttonStyle(.plain)
                                }
                                
                                Text(movie.releaseDate)
                                    .font(.caption)
                                
                                Text(movie.description)
                                    .multilineTextAlignment(.leading)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                    
                case .error(let error):
                    Text("Something went wrong: \(error)")
                }
            }
            .navigationTitle("IMDB Movies")
            .onAppear {}
            .onDisappear {}
            .task {
                await viewModel.fetchMovies()
            }
        }
    }
    
    
}

#Preview {
    ContentView()
}
