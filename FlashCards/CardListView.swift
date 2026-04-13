//
//  CardListView.swift
//  FlashCards
//
//  Created by Louise Verbeke on 13/04/2026.
//

import SwiftUI
import SwiftData

struct CardListView: View {
    
    @Query var FlashCards: [FlashCard]
    @State private var sheetIsPresented = false
   @Environment(\.modelContext) var modelContext
    @State private var selectedSegment: Segments = .front
    
    enum Segments: String, CaseIterable{
        case front = "front"
        case back = "back"
        
    }
    var cards: [FlashCard] {
        switch selectedSegment {
        case .front:
            return FlashCards
        case .back:
            return FlashCards
        }
    }
    var body: some View {
        NavigationStack{
            Picker("", selection: $selectedSegment) {
                ForEach(Segments.allCases, id: \.self) { segment in
                    Text(segment.rawValue)
                }
            }
            .pickerStyle(.segmented)
            List(cards) { flashcard in
                NavigationLink("English/Spanish"){
                    DetailView(flashcard : flashcard)
                }
                .swipeActions{
                    Button("", systemImage: "trash", role: .destructive){
                        modelContext.delete(flashcard)
                        guard let _ = try? modelContext.save() else {
                            print("failed to delete")
                            return
                        }
                    }
                }
            }
            .listStyle(.plain)
                .navigationTitle("Flashcards:")
                .toolbar{
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add", systemImage: "plus") {
                            sheetIsPresented = true
                        }
                    }
                }
                .sheet(isPresented: $sheetIsPresented) {
                    NavigationStack{
                        DetailView(flashcard: FlashCard())
                    }
                }
            }
        }
    }
#Preview {
    CardListView()
        .modelContainer(FlashCard.preview)
}
