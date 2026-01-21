//
//  AuthCoordinator.swift
//  Run
//
//  Created by ednardo alves on 19/01/26.
//

import Combine
import Foundation
import SwiftUI

class AuthCoordinator: ObservableObject {
    @Published var flow: AuthFlow = .login
    @Published var navigation = NavigationPath()

    weak var coordinator: AppCoordinator?

    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }

    func navigate(to route: AuthRoute) {
        navigation.append(route)
    }

    func goBack() {
        guard !navigation.isEmpty else { return }
        navigation.removeLast()
    }

    func loginSuccess() {
        coordinator?.isLoggedIn = true
    }
}
