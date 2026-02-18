//
//  SinglePlayerGame.swift
//  RockPaperScissorsApp
//
//

import SwiftUI

struct SinglePlayerGame: View {
    @State var titleText: String = "Take your pick"
    @State private var buttonTapped: Moves? = nil
    @State private var secondTap: Bool = false
    @State private var opponentMove: Moves? = nil
    @State private var showResult: Bool = false
    @State private var navigateToResult: Bool = false    
    @State private var playerScore: Int = 0
    @State private var opponentScore: Int = 0
    @State private var round: Int = 1
    
    var body: some View {
            ZStack {
                VStack {
                    LargeTitle(largeTitle: titleText)
                    Score(scoreShows: "\(playerScore):\(opponentScore)")
                        .opacity(secondTap == false ? 1 : 0)
                    Spacer()
                }
                RectangleChoice1(titleText: $titleText,
                                buttonTapped: $buttonTapped,
                                secondTap: $secondTap,
                                opponentMove: $opponentMove,
                                showResult: $showResult,
                                updateScore: updateScore)
                
                
            }
            .navigationTitle("Round #\(round)")
            .navigationDestination(isPresented: $showResult) {
                if let player = buttonTapped,
                   let opponent = opponentMove {
                    Result(
                        player: player,
                        opponent: opponent,
                        onRestart: {
                            restartGame()
                            round += 1
                        }, showResult: $showResult,
                        playerScore: $playerScore,
                        opponentScore: $opponentScore,
                        round: $round
                    )
                } else {
                    Text("Error: no moves found")
                }
            }
            
        
        
    }
    
    func updateScore(player: Moves, opponent: Moves) {
        if player == opponent { return }
        if player.beats(opponent) {
            playerScore += 1
        } else {
            opponentScore += 1
        }
    }
    
    func restartGame() {
        titleText = "Take your pick"
        buttonTapped = nil
        opponentMove = nil
        secondTap = false
    }
}

struct LargeTitle: View {
    var largeTitle: String
    
    var body: some View {
        Text(largeTitle)
            .font(.system(size: 54, weight: .bold))
            .padding(.top, 32)
            .multilineTextAlignment(.center)
    }
}

struct Score: View {
    var scoreShows: String
    
    var body: some View {
        Text("Score \(scoreShows)")
            .padding(.top, 12)
            .font(.system(size: 17))
            .foregroundColor(Color(red: 103/255, green: 80/255, blue: 164/255))
    }
}

struct RectangleChoice1: View {
    @Binding var titleText: String
    @Binding var buttonTapped: Moves?
    @Binding var secondTap: Bool
    @Binding var opponentMove: Moves?
    @Binding var showResult: Bool
    
    
    let items: [Moves] = [.rock, .paper, .scissors]
    
    var updateScore: (Moves, Moves) -> Void
    var body: some View {
        ZStack {
            if !secondTap {
                ZStack {
                    VStack (spacing: 24) {
                        Spacer()
                            .frame(height: 202)
                        ForEach (items, id: \.self) { item in
                            RoundedEmojiRectangle(text: item.rawValue)
                                .opacity(buttonTapped == nil || buttonTapped == item ? 1 : 0)
                                .onTapGesture {
                                    if buttonTapped == item {
                                        secondTap = true
                                        titleText = "Your \n opponent is \n thinking"
                                        
                                    } else {
                                        titleText = "Your pick"
                                        buttonTapped = item
                                        secondTap = false
                                    }
                                }
                        }
                        Spacer()
                    }
                    VStack {
                        Spacer()
                        ChangeMindButton(buttonTapped: $buttonTapped, titleText: $titleText)
                            .opacity(buttonTapped == nil ? 0 : 1)
                    }
                }
            }
            else {
                SinglePlayerOpponent(opponentMove: $opponentMove,
                                     showResult: $showResult,
                                     buttonTapped: $buttonTapped,
                                     updateScore: updateScore)
            }
            
        }
    }
    
}

struct ChangeMindButton: View {
    @Binding var buttonTapped: Moves?
    @Binding var titleText: String
    
    var body: some View {
        Button(action:{
            withAnimation(.easeOut(duration: 0.3)) {
                buttonTapped = nil
                titleText = "Take your pick"
            }
        }){
            Text("I changed my mind")
                .frame(width: 358, height: 50)
                .font(.system(size: 16, weight: .medium))
                .background(Color(red: 103/255, green: 80/255, blue: 164/255))
                .foregroundColor(.white)
                .cornerRadius(8)
        }
        
    }
}


struct RoundedEmojiRectangle: View {
    var text: String
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 48)
                .fill(Color(red: 243/255, green: 242/255, blue: 248/255))
                .frame(height: 126)
                .padding(.horizontal, 16)
            Text(text)
                .font(.system(size: 80))
        }
    }
}



