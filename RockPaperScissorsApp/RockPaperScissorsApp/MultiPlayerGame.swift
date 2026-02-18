import SwiftUI

struct MultiPlayerGame: View {
    @State var titleText: String = "Take your pick"
    @State private var buttonTapped: Moves? = nil
    @State private var secondTap: Bool = false
    @State private var opponentMove: Moves? = nil
    @State private var showResult: Bool = false
    @State private var navigateToResult: Bool = false
    @State private var playerScore: Int = 0
    @State private var opponentScore: Int = 0
    @State private var round: Int = 1
    @State private var opponentStage: Bool = false
    @State private var showReadyButton: Bool = false
    
    var body: some View {
        ZStack {
            VStack {
                LargeTitle(largeTitle: titleText)
                Score(scoreShows: "\(playerScore):\(opponentScore)")
                    .opacity(secondTap == false ? 1 : 0)
                Spacer()
            }
            RectangleChoice2(
                titleText: $titleText,
                buttonTapped: $buttonTapped,
                secondTap: $secondTap,
                opponentMove: $opponentMove,
                showResult: $showResult,
                showReadyButton: $showReadyButton,
                opponentStage: $opponentStage,
                updateScore: updateScore
            )
        }
        .navigationTitle("Round #\(round)")
        .navigationDestination(isPresented: $showResult) {
            if let player = buttonTapped,
               let opponent = opponentMove {
                Result(
                    player: player,
                    opponent: opponent,
                    onRestart: {
                        newRound()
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
    
    func newRound() {
        titleText = "Take your pick"
        buttonTapped = nil
        opponentMove = nil
        secondTap = false
        opponentStage = false
        showReadyButton = false
    }
}

struct RectangleChoice2: View {
    @Binding var titleText: String
    @Binding var buttonTapped: Moves?
    @Binding var secondTap: Bool
    @Binding var opponentMove: Moves?
    @Binding var showResult: Bool
    @Binding var showReadyButton: Bool
    @Binding var opponentStage: Bool
    
    let items: [Moves] = [.rock, .paper, .scissors]
    
    var updateScore: (Moves, Moves) -> Void
    var body: some View {
        ZStack {
            if !secondTap && !opponentStage {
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
                                        showReadyButton = true
                                        titleText = "Pass the \n phone to your \n opponent"
                                    } else {
                                        titleText = "Your pick"
                                        buttonTapped = item
                                        secondTap = false
                                        showReadyButton = false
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
            else if secondTap && !opponentStage {
                VStack(spacing: 24) {
                    Spacer()
                    Button("Ready to continue") {
                        opponentStage = true
                        secondTap = false
                        titleText = "Your pick"
                    }
                    .frame(width: 358, height: 50)
                    .font(.system(size: 16, weight: .medium))
                    .background(Color(red: 103/255, green: 80/255, blue: 164/255))
                    .foregroundColor(.white)
                    .cornerRadius(8)

                }
            }
            else if opponentStage {
                ZStack {
                    VStack (spacing: 24) {
                        Spacer()
                            .frame(height: 202)
                        ForEach (items, id: \.self) { item in
                            RoundedEmojiRectangle(text: item.rawValue)
                                .opacity(opponentMove == nil || opponentMove == item ? 1 : 0)
                                .onTapGesture {
                                    opponentMove = item
                                    if let player = buttonTapped, let opponent = opponentMove {
                                        updateScore(player, opponent)
                                        showResult = true
                                    }
                                }
                        }
                        Spacer()
                    }
                }
                
                
            }
        }
        
    }
    
}
