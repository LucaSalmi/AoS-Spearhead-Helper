//
//  Untitled.swift
//  AoS Spearhead Helper
//
//  Created by Luca Salmi on 2025-09-26.
//

enum Phase {
    case hero
    case movement
    case shooting
    case charge
    case fight
    case endTurn
    case passive
    case none
}

struct CardModel: Hashable {
    let phase: Phase
    let title: String
    let description: String
    let data: String
    
}
