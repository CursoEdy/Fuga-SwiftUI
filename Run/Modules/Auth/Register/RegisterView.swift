//
//  RegisterView.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import SwiftUI

struct RegisterView: View {
    @ObservedObject var coordinator: AuthCoordinator
    
    var body: some View {
        Text("Registrar nova conta.")
        
        Button(action: {
            coordinator.goBack()
        }) {
            Text("Voltar")
        }
    }
}

