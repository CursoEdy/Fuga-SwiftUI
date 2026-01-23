//
//  MainStackView.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import SwiftUI

struct MainStackView: View {
    @ObservedObject var coordinator: MainCoordinator

    var body: some View {
        TabView(selection: $coordinator.flow) {
            
            NavigationStack(path: coordinator.paths(for: .home)) {
                HomeView(coordinator: coordinator)
            }
            .tabItem {
                Label("Inicio", systemImage: "house.fill")
            }
            .tag(MainFlow.home)

            NavigationStack(path: coordinator.paths(for: .settings)) {
                SettingsView(coordinator: coordinator)
            }
            .tabItem {
                Label("Perfil", systemImage: "person.crop.circle.fill")
            }
            .tag(MainFlow.settings)
        }
    }
}
