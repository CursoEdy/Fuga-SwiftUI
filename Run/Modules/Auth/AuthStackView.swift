//
//  AuthStackView.swift
//  Run
//
//  Created by ednardo alves on 19/01/26.
//

import SwiftUI

struct AuthStackView: View {
    @StateObject var coordinator: AuthCoordinator
    
    var body: some View {
        NavigationStack(path: $coordinator.navigation) {
            LoginView(coordinator: coordinator)
                .navigationDestination(for: AuthRoute.self) { route in
                    switch route {
                    case .register:
                        RegisterView(coordinator: coordinator)
                    case .recoverAccout:
                        RecoverAccountView(coordinator: coordinator)
                    }
                }
        }
    }
}

#Preview {
    AuthStackView(coordinator: AuthCoordinator(coordinator: AppCoordinator()))
}
