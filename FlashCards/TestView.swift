//
//  TestView.swift
//  FlashCards
//
//  Created by Louise Verbeke on 26/04/2026.
//
import SwiftUI

struct TestView: View {
    @State var cards: [FlashCard]
    @State private var card = FlashCard()
    @State private var cardList: [FlashCard] = []
    @State private var reveal = false
    @State private var isDoneAnimating = true
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack{
            Spacer()
            ZStack{
                Rectangle()
                    .stroke(.gray, lineWidth: 2)
                    .frame(height: 300)
                Text(card.front)
                    .font(.largeTitle)
                    .bold()
                
            }
            Spacer()
            ZStack{
                Rectangle()
                    .stroke(.gray, lineWidth: 2)
                    .frame(height: 300)
                    .rotation3DEffect(isDoneAnimating ? .degrees(0) : .degrees(180), axis: (0, 1, 0))
                
                if reveal {
                    VStack {
                        Text(card.back)
                            .font(.largeTitle)
                            .bold()
                        
                        if !cardList.isEmpty {
                            Button("Next") {
                                card = cardList.removeFirst()
                                isDoneAnimating = false
                                reveal.toggle()
                                withAnimation(.default) {
                                    isDoneAnimating = true
                                }
                                
                            }
                            .buttonStyle(.borderedProminent)
                            .font(.title2)
                        } else {
                            Text("You've Gone Through All cards!")
                                .font(.title2)
                            
                            Button("Restart") {
                                cardList = cards.shuffled()
                                card = cardList.removeFirst()
                                isDoneAnimating = false
                                reveal.toggle()
                                withAnimation(.default) {
                                    isDoneAnimating = true
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            .font(.title2)
                        }
                    }
                    .rotation3DEffect(isDoneAnimating ? .degrees(0) : .degrees(180), axis: (0, 1, 0))
                } else {
                    Button("Reveal Answer") {
                        isDoneAnimating = false
                        reveal.toggle()
                        withAnimation(.default) {
                            isDoneAnimating = true
                        }
                    }
                    .font(.title2)
                    .buttonStyle(.borderedProminent)
                    .rotation3DEffect(isDoneAnimating ? .degrees(0) : .degrees(180), axis: (0, 1, 0))
                }
            }
        }
        .padding()
        .onAppear {
            cardList = cards.shuffled()
            card = cardList.removeFirst()
        }
        .toolbar {
            ToolbarItem(placement:.cancellationAction) {
                Button("Back", systemImage: "chevron.left") {
                    dismiss() }
                }
            }
        }
    }
    #Preview {
        NavigationStack {
            TestView(cards: [FlashCard(front: "One", back: "Uno"), FlashCard(front: "Two", back: "Dos"),
                             FlashCard(front: "Three", back: "Tres")])
        }
    }
