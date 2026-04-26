//
//  FlashCardsApp.swift
//  FlashCards
//
//  Created by Louise Verbeke on 13/04/2026.
//
import SwiftUI
import SwiftData

@main
struct FlashCardsApp: App {
    var body: some Scene {
        WindowGroup {
            CardListView()
                .modelContainer(for: FlashCard.self)
        }
    }
    
    init() {
        print(URL.applicationSupportDirectory.path(percentEncoded: false))
    }
}
