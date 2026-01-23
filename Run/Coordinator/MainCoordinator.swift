//
//  MainCoordinator.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import Combine
import Foundation
import SwiftUI

class MainCoordinator: ObservableObject {
    @Published var flow: MainFlow = .home
    @Published private var paths: [MainFlow: NavigationPath] = [
        .home: NavigationPath(),
        .settings: NavigationPath(),
    ]

    weak var coordinator: AppCoordinator?

    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }

    func paths(for stack: MainFlow) -> Binding<NavigationPath> {
        Binding {
            self.paths[stack] ?? NavigationPath()
        } set: {
            self.paths[stack] = $0
        }
    }

    func navigate<Route: Hashable>(to route: Route, in stack: MainFlow) {
        paths[stack]?.append(route)
    }

    func goBack(in stack: MainFlow) {
        guard let path = paths[stack], !path.isEmpty else { return }
        paths[stack]?.removeLast()
    }

    func logout() {
        coordinator?.isLoggedIn = false
        paths = [
            .home: NavigationPath(),
            .settings: NavigationPath(),
        ]
        flow = .home
    }
}
