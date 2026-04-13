//
//  DetailView.swift
//  FlashCards
//
//  Created by Louise Verbeke on 13/04/2026.
//

import SwiftUI
import SwiftData

struct DetailView: View {
    @Environment(\.modelContext) var modelContext
    @Environment(\.dismiss) var dismiss
    
    @State var flashcard: FlashCard
    
    @State private var front = ""
    @State private var back = ""
    @State private var notes = ""
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("front:")
                .fontWeight(.bold)
            TextField("front", text: $front, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
            Text("Back:")
                .fontWeight(.bold)
            TextField("back", text: $back, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
            Text("Notes:")
                .fontWeight(.bold)
            TextField("notes", text: $notes, axis: .vertical)
                .textFieldStyle(.roundedBorder)
                .overlay {
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(.gray, lineWidth: 2)
                }
        }
        .font(.title2)
        .padding(.horizontal)
        .onAppear{
            front = flashcard.front
            back = flashcard.back
            notes = flashcard.notes
        }
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("", systemImage: "xmark") {
                    flashcard.front = front
                    flashcard.back = back
                    flashcard.notes = notes
                    modelContext.insert(flashcard)
                    guard let _ = try? modelContext.save() else {
                        print("error")
                        return
                    }
                    dismiss()
                }
            }
        }
    }
}
#Preview {
    NavigationStack {
        DetailView(flashcard : FlashCard(front: "swift", back: "el vencejo", notes: "This refers to the bird. The programming language is 'El Swift'"))
    }
}

