//
//  DetailView.swift
//  FlashCards
//
//  Created by Louise Verbeke on 13/04/2026.
//
import SwiftUI
import SwiftData

struct DetailView: View {
    @State var card: FlashCard
    @State private var front = ""
    @State private var back = ""
    @State private var notes = ""
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(alignment: .leading){
            Text("Front:")
                .bold()
            
            TextField("front", text: $front)
                .textFieldStyle(.roundedBorder)
            
            Text("Back:")
                .bold()
            
            TextField("back", text: $back)
                .textFieldStyle(.roundedBorder)
            
            Text("Notes:")
                .bold()
            
            TextField("notes", text: $notes)
                .textFieldStyle(.roundedBorder)
            
            Spacer()
        }
        .autocorrectionDisabled()
        .font(.title)
        .padding(.horizontal)
        .navigationBarBackButtonHidden()

        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel", systemImage: "xmark") {
                    dismiss()
                }
            }
            
            ToolbarItem(placement: .confirmationAction) {
                Button("Save", systemImage: "checkmark") {
                    card.front = front
                    card.back = back
                    card.notes = notes
                    
                    modelContext.insert(card)
                    
                    guard let _ = try? modelContext.save() else {
                        print("ERROR: Save on DetailView did not work.")
                        return
                    }
                    dismiss()
                }
            }
        }
        .onAppear {
            front = card.front
            back = card.back
            notes = card.notes
        }
    }
        
}

#Preview {
    NavigationStack {
        DetailView(card: FlashCard(front: "swift", back: "el vencejo", notes: "This refers to the bird. The programming language is 'El Swift'"))
    }
}
