//
//  MainViewModel.swift
//  AoS Spearhead Helper
//
//  Created by Luca Salmi on 2025-09-26.
//

import Observation

@Observable
class MainViewModel {
    var selectedEnhancement: CardModel = CardModel(phase: .none, title: "", description: "", data: "")
    let enhancements: [CardModel] = [
        CardModel(phase: .fight, title: "Cage of Warp Lightning", description: "Declare: Pick a visible enemy unit within 6'' of your general and roll a dice. /n Effect: On a 2+, the enemy unit has Strike-Last this phase, on a 1, inflict 1 mortal damage on your general.", data: "Once per Battle, Any Combat phase"),
        CardModel(phase: .fight, title: "Scurry Away", description: "Roll a dice. On a 3+ this unit can immediately use the Retreat ability as if it were your movement phase. If it does so, no mortal damage is inflicted on it.", data: "Any Combat phase"),
        CardModel(phase: .passive, title: "Skilled Manipulator", description: "Effect: Your general has Ward (4+) while they are within 1' of any friendly Clanrats units.", data: "Passive"),
        CardModel(phase: .hero, title: "Skitterleap", description: "Declare: Make a casting roll of 2D6. /n Effect: On a 6+, remove your general from the battlefield and set them up again on the battlefield more than 6' from all enemy units. /n They cannot use Move abilities in the following movement phase.", data: "Passive")
    ]
    
    var selectedAbility: CardModel = CardModel(phase: .none, title: "", description: "", data: "")
    let regimentAbilities: [CardModel] = [
        CardModel(phase: .fight, title: "ENDLESS SWARM OF RATS", description: "Effect: When a friendly Clanrats unit uses its ‘Seething Swarm’ ability, you can return D6 slain models to that unit instead of D3.", data: "passive"),
        CardModel(phase: .passive, title: "WARPSTONE-LACED ARMOUR", description: "Used By: Your Stormfiends unit. /n Effect: Your Stormfiends unit has Ward (4+) this phase.", data: "Once Per Battle, Reaction: Opponent declared an Attack ability and targeted your Stormfiends unit")
        ]
    
    let greySeer = WarscrollModel(name: "Grey Seer - General", movement: 6, health: 5, control: 2, save: 6, abilities: [
        CardModel(phase: .hero,
                  title: "WILL OF THE HORNED RAT",
                  description: "Declare: Pick a friendly unit wholly within 13' of this unit to be the target, then roll a dice. Effect: On a 3+, add the roll to the target’s control score until the start of your next turn.",
                  data: "Your Hero Phase"),
        CardModel(phase: .hero,
                  title: "Wither",
                  description: "Declare: Pick a visible enemy unit within 13' of this to be the target, then make a casting roll of 2D6. Effect: On a 6+, inflict D3 mortal damage on the target.",
                  data: "Your Hero Phase")
    ], meleeWeaponProfile: WeaponProfile(name: "Warpstone Staff", attacks: 3, hit: 4, wound: 4, rend: 1, damage: "D3", range: nil), rangedWeaponProfile: nil)
    
    let stormfiends = WarscrollModel(name: "Stormfiends", movement: 6, health: 6, control: 2, save: 4, abilities: [
        CardModel(phase: .passive,
                  title: "Shock Gauntlet",
                  description: "Each time an attack made with this unit’s Gauntlets scores a critical hit, that attack scores D6 hits instead of 1 (make a wound roll for each hit).",
                  data: "Passive"),
    ], meleeWeaponProfile: WeaponProfile(name: "Warpstone Staff", attacks: 3, hit: 4, wound: 4, rend: 1, damage: "D3", range: nil), rangedWeaponProfile: nil)
}
