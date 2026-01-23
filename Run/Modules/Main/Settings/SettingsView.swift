//
//  SettingsView.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var coordinator: MainCoordinator
    
    var body: some View {
        Text("Configurações view")
        
        Button(action: {
            coordinator.logout()
        }) {
            Text("voltar")
        }
    }
}

