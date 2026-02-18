import SwiftUI
struct SinglePlayerOpponent: View {
    @Binding var opponentMove: Moves?
    @Binding var showResult: Bool
    @Binding var buttonTapped: Moves?
    var updateScore: (Moves, Moves) -> Void
    @State private var showSpinner = true
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 48)
                .fill(Color(red: 243/255, green: 242/255, blue: 248/255))
                .frame(height: 126)
                .padding(.horizontal, 16)
            
            if showSpinner {
                ProgressView()
                    .scaleEffect(2.0)
            } else {
                Text(opponentMove?.rawValue ?? "")
                    .font(.system(size: 80))
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                opponentMove = Moves.allCases.randomElement()!
                if let player = buttonTapped, let opponent = opponentMove {
                    updateScore(player, opponent)
                }
                showSpinner = false
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.7) {
                    showResult = true
                }
            }
        }
    }
}

