//
//  RunApp.swift
//  Run
//
//  Created by ednardo alves on 18/01/26.
//

import SwiftUI

@main
struct RunApp: App {
    @StateObject var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            if appCoordinator.isLoggedIn {
                MainStackView(
                    coordinator: MainCoordinator(coordinator: appCoordinator)
                )
            } else {
                AuthStackView(
                    coordinator: AuthCoordinator(coordinator: appCoordinator)
                )
            }
        }
    }
}
