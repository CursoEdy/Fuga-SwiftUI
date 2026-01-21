//
//  MainStackView.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import SwiftUI

struct MainStackView: View {
    @StateObject var coordinator: MainCoordinator
    
    var body: some View {
        NavigationStack(path: $coordinator.navigation) {
            HomeView(coordinator: coordinator)
            //Destination
        }
    }
}

#Preview {
    MainStackView(coordinator: MainCoordinator(coordinator: AppCoordinator()))
}
