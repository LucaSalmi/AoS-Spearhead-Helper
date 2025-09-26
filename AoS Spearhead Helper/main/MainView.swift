//
//  MainView.swift
//  AoS Spearhead Helper
//
//  Created by Luca Salmi on 2025-09-26.
//

import SwiftUI
import Observation

struct MainView: View {
    @State private var vm = MainViewModel()

    var body: some View {
        ScrollView {
            createPicker("Enhancement",
                         selected: $vm.selectedEnhancement,
                         items: vm.enhancements)
            createPicker("Regiment Ability",
                         selected: $vm.selectedAbility,
                         items: vm.regimentAbilities)
        }
        .padding(.vertical, Spacings.small.rawValue)
    }
    
    private func createPicker(_ title: String,
                              selected: Binding<CardModel>,
                              items: [CardModel]) -> some View {
        Picker(title, selection: selected) {
            ForEach(items, id: \.self) { item in
                Text(item.title)
            }
        }
        .padding(.horizontal, Spacings.large.rawValue)
        .pickerStyle(.palette)
    }
}

#Preview {
    MainView()
}
