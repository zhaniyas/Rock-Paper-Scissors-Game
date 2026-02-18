//
//  Moves.swift
//  RockPaperScissorsApp
//
//

import SwiftUI

enum Moves: String, CaseIterable {
    case rock = "🗿"
    case paper = "📃"
    case scissors = "✂️"
    
    func beats(_ other: Moves) -> Bool {
        switch (self, other) {
        case (.rock, .scissors), (.scissors, .paper), (.paper, .rock):
            return true
        default:
            return false
        }
    }
}
    

