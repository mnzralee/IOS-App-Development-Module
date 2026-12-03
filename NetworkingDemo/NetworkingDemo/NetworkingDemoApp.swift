//
//  NetworkingDemoApp.swift
//  NetworkingDemo
//
//  Created by Pubudu Mihiranga on 2026-10-28.
//

import SwiftUI
import SwiftData

@main
struct NetworkingDemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: FavouriteMovie.self)
    }
}
