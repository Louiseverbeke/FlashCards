//
//  CardListView.swift
//  FlashCards
//
//  Created by Louise Verbeke on 13/04/2026.
//
import SwiftUI
import SwiftData

struct CardListView: View {
    @Query var cards: [FlashCard]
    @State private var sheetIsPresented = false
    @State private var testYourselfIsPresented = false
    @Environment(\.modelContext) var modelContext
    
    var body: some View {
        NavigationStack {
            List(cards) { card in
                NavigationLink {
                    DetailView(card: card)
                } label: {
                    Text("\(card.front) / \(card.back)")
                        .font(.title)
                }
                .swipeActions {
                    Button("", systemImage: "trash", role: .destructive) {
                        modelContext.delete(card)
                        guard let _ = try? modelContext.save() else {
                            print("ERROR")
                            return
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("Flash Cards:")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "plus") {
                        sheetIsPresented.toggle()
                    }
                }
            }
            Button("Test Yourself", systemImage: "graduationcap") {
                testYourselfIsPresented.toggle()
            }
            .font(.title2)
            .buttonStyle(.glassProminent)
        }
        .sheet(isPresented: $sheetIsPresented) {
            NavigationStack {
                DetailView(card: FlashCard())
            }
        }
        .fullScreenCover(isPresented: $testYourselfIsPresented) {
            NavigationStack {
                TestView(cards: cards)
            }
        }
    }
}

#Preview {
    CardListView()
        .modelContainer(FlashCard.preview)
}
