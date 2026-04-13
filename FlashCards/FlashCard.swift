//
//  FlashCard.swift
//  FlashCards
//
//  Created by Louise Verbeke on 13/04/2026.
//

import Foundation
import SwiftData

@Model
class FlashCard{
    var front: String
    var back: String
    var notes: String
    
    init(front: String, back: String, notes: String) {
        self.front = front
        self.back = back
        self.notes = notes
    }
    convenience init() {
        self.init(front: "", back: "", notes: "")
    }
}
extension FlashCard{
    @MainActor
    static var preview: ModelContainer{
        let container = try! ModelContainer(for: FlashCard.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
        container.mainContext.insert(FlashCard(front: "Hello", back: "Hola", notes: ""))
        container.mainContext.insert(FlashCard(front: "Bad", back: "Malo", notes: ""))
        container.mainContext.insert(FlashCard(front: "Bunny", back: "El Conejo", notes: ""))
        container.mainContext.insert(FlashCard(front: "Good", back: "Bien", notes: ""))
        
        
        return container
    }
}
