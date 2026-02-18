import SwiftUI

struct Result: View {
    var player: Moves
    var opponent: Moves
    let onRestart: () -> Void
    @Binding var showResult: Bool
    @Binding var playerScore: Int
    @Binding var opponentScore: Int
    @Binding var round: Int
    
    var body: some View {
            ZStack {
                VStack {
                    Text(resultText())
                        .foregroundStyle(
                            LinearGradient(
                                gradient: {
                                    if resultText() == "Win!" {
                                        return Gradient(colors: [Color(red: 0.71, green: 0.93, blue: 0.61),
                                                                 Color(red: 0.14, green: 0.68, blue: 0.26)])
                                    } else if resultText() == "Tie!" {
                                        return Gradient(colors: [Color(red: 1.0, green: 0.8, blue: 0.0),
                                                                 Color(red: 1.0, green: 0.36, blue: 0.0)])
                                    } else {
                                        return Gradient(colors: [Color(red: 1.0, green: 0.41, blue: 0.38),
                                                                 Color(red: 0.99, green: 0.30, blue: 0.30)])
                                    }
                                }(),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .font(.system(size: 54, weight: .bold))
                        .padding(.top, 32)
                        .multilineTextAlignment(.center)
                    Score(scoreShows:  "\(playerScore):\(opponentScore)")
                    Spacer()
                }
                HStack {
                    ZStack {
                        RoundedRectangle(cornerRadius: 48)
                            .fill(Color(red: 243/255, green: 242/255, blue: 248/255))
                            .frame(width: 198, height: 126)
                            .padding(.horizontal, 16)
                        Text(player.rawValue)
                            .font(.system(size: 80))
                    }
                    .offset(x: 48, y: -48)
                    ZStack {
                        RoundedRectangle(cornerRadius: 48)
                            .fill(Color(red: 243/255, green: 242/255, blue: 248/255))
                            .frame(width: 198, height: 126)
                            .padding(.horizontal, 16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 48)
                                    .stroke(Color.white, lineWidth: 10)
                                    .offset(x: 10, y: 0)
                            )
                        Text(opponent.rawValue)
                            .font(.system(size: 80))
                    }
                    .offset(x: -48, y: 48)
                }
                .frame(height: 300)
                .padding(.horizontal, 24)
                
                VStack {
                    Spacer()
                    Button(action:{
                        onRestart()
                        showResult = false
                    }){
                        Text("Another round")
                            .frame(width: 358, height: 50)
                            .font(.system(size: 16, weight: .medium))
                            .background(Color(red: 103/255, green: 80/255, blue: 164/255))
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
            }
            .navigationTitle("Round #\(round)")        
    }
  
    func resultText() -> String {
        if player == opponent {  "Tie!" }
        else if player.beats(opponent) { "Win!" }
        else { "Lose!" }
    }
    
    func resultColor() -> Color {
        if player == opponent { return .orange }
        return player.beats(opponent) ? .green : .red
    }
}


