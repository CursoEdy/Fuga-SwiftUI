//
//  HomeView.swift
//  Run
//
//  Created by ednardo alves on 18/01/26.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var coordinator: MainCoordinator
    
    var body: some View {
        Text("Home View")
        
        Button(action: {
            coordinator.logout()
        }) {
            Text("Sair")
                .foregroundColor(.red)
        }
    }
}

#Preview {
    HomeView(coordinator: MainCoordinator(coordinator: AppCoordinator()))
}
