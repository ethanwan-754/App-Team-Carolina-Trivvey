//
//  ContentView.swift
//  Trivvey
//
//  Created by Ethan Wan on 11/7/25.
//

import SwiftUI

struct ContentView: View {
    @State private var triviaQuestions: [TriviaQuestion] = []
        
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(triviaQuestions, id: \.self)
                {
                    quizQuestion in
                    NavigationLink {
                        QuestionView(question: quizQuestion)
                    } label: {
                        Text(quizQuestion.question)
                    }
                }
            }
            .navigationTitle("Trivvey")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        triviaQuestions.shuffle()
                    }
                label:
                    {
                        Image(systemName: "shuffle.circle")
                    }
                }
            }
        }
        .onAppear {
            let url: URL = Bundle.main.url(forResource: "questions", withExtension: "json")!
            let data = try! Data(contentsOf: url)
            triviaQuestions = try! JSONDecoder().decode([TriviaQuestion].self, from: data)
        }
    }
}

struct TriviaQuestion: Codable, Hashable {
    let question: String
    let A: String
    let B: String
    let C: String
    let D: String
    let answer: String
    
}

struct QuestionView: View
{
    let question: TriviaQuestion
    @State private var response: String = ""
    var body: some View
    {
        VStack
        {
            Text(question.question)
                .bold()
                .padding()
                .frame(width: 300, height: 100)
                .background (
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.black, lineWidth: 2)
                        .fill(Color.white)
                )
            
            Spacer()
            VStack {
                HStack {
                    Button {
                        if (question.answer == "A")
                        { response = "Correct"
                        }
                        else
                        {
                            response = "Incorrect. Please Try Again!"
                        }
                    }
                label:
                    {
                        Text("A. \(question.A)")
                            .foregroundColor(.black)
                            .bold()
                            .padding()
                            .frame(width: 150, height: 100)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 2)
                                    .fill(Color.white)
                            )
                        
                    }
                    .padding(.horizontal)
                    Spacer()
                    Button {
                        if (question.answer == "B") { response = "Correct"
                        }
                        else {
                            response = "Incorrect. Please Try Again!"
                        }
                    }
                label:
                    {
                        Text("B. \(question.B)")
                            .foregroundColor(.black)
                            .bold()
                            .padding()
                            .frame(width: 150, height: 100)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 2)
                                    .fill(Color.white)
                            )
                    }
                    .padding(.horizontal)
                }
                
                HStack {
                    Button {
                        if (question.answer == "C")
                        {
                            response = "Correct"
                        }
                        else {
                            response = "Incorrect. Please Try Again!"
                        }
                    }
                label:
                    {
                        Text("C. \(question.C)")
                            .foregroundColor(.black)
                            .bold()
                            .padding()
                            .frame(width: 150, height: 100)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 2)
                                    .fill(Color.white)
                            )
                    }
                    .padding(.horizontal)
                    Spacer()
                    Button {
                        if (question.answer == "D")  { response = "Correct"
                        }
                        else
                        { response = "Incorrect. Please Try Again!"
                        }
                    }
                label:
                    {
                        Text("D. \(question.D)")
                            .foregroundColor(.black)
                            .bold()
                            .padding()
                            .frame(width: 150, height: 100)
                            .background(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color.blue, lineWidth: 2)
                                    .fill(Color.white)
                            )
                    }
                    .padding(.horizontal)
                }
                .offset(x: 0, y: 50)
              
                    
            }
            .offset(x:0, y: -375)
            Text(response)
        }
    }
}

#Preview {
    ContentView()
}

