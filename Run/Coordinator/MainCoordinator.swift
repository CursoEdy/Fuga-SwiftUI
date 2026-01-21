//
//  MainCoordinator.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import Foundation
import Combine
import SwiftUI

class MainCoordinator: ObservableObject {
    @Published var flow: MainFlow = .home
    @Published var navigation = NavigationPath()
    
    weak var coordinator: AppCoordinator?
    
    init(coordinator: AppCoordinator) {
        self.coordinator = coordinator
    }
    
    func logout() {
        coordinator?.isLoggedIn = false
    }
}
