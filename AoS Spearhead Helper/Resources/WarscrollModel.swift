//
//  WarscrollModel.swift
//  AoS Spearhead Helper
//
//  Created by Luca Salmi on 2025-09-26.
//

struct WarscrollModel {
    let name: String
    let movement: Int
    let health: Int
    let control: Int
    let save: Int
    let abilities: [CardModel]?
    let meleeWeaponProfile: WeaponProfile
    let rangedWeaponProfile: WeaponProfile?
}

struct WeaponProfile {
    let name: String
    let attacks: Int
    let hit: Int
    let wound: Int
    let rend: Int
    let damage: String
    let range: Int?
}

