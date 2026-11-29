//
//  KanjiyomiApp.swift
//  Kanjiyomi
//

import SwiftData
import SwiftUI

@main
struct KanjiyomiApp: App {
    var sharedModelContainer: ModelContainer = {
        do {
            return try ModelContainer.kanjiyomi(ModelConfiguration(isStoredInMemoryOnly: false))
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
