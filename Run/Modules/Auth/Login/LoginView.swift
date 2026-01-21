//
//  LoginView.swift
//  Run
//
//  Created by ednardo alves on 18/01/26.
//

import SwiftUI

struct LoginView: View {
    @ObservedObject var coordinator: AuthCoordinator
    
    var body: some View {
        Text("Login View")
        
        Button(action: {
            coordinator.loginSuccess()
        }) {
            Text("Entrar")
                .foregroundColor(.green)
        }
        
        Button(action: {
            coordinator.navigate(to: .register)
        }) {
            Text("Criar nova conta!")
        }
    }
}

#Preview {
//    LoginView()
}
