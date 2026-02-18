//
//  ContentView.swift
//  RockPaperScissorsApp
//
//

import SwiftUI

struct ContentView: View {
    
    var body: some View {
        NavigationStack {
            
            ZStack {
                Image("BackgroundImage")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                VStack {
                     Text("Welcome to \n the game!")
                        .font(.system(size: 54, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top, 120)
                        .padding(.horizontal, 16)
                        .multilineTextAlignment(.center)
                    Spacer()
                }
                VStack {
                    Spacer()
                    LowerButton(title: "Single Player", destination: SinglePlayerGame())
                      
                    LowerButton(title: "Multi Player", destination: MultiPlayerGame())
                }
            }
        }
    }
}

struct LowerButton<Destination: View>: View {
    let title: String
    let destination: Destination
    @State private var isActive = false
    
    var body: some View {
        Button(action:{
            isActive = true
        }){
            Text(title)
                .frame(width: 358, height: 50)
                .font(.system(size: 16, weight: .medium))
                .background(Color(red: 103/255, green: 80/255, blue: 164/255))
                .foregroundColor(.white)
                .cornerRadius(8)
        }
        .navigationDestination(isPresented: $isActive) {
            destination
        }
    }
}

#Preview {
    ContentView()
}
