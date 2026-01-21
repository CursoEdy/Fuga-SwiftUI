//
//  RecoverAccountView.swift
//  Run
//
//  Created by ednardo alves on 21/01/26.
//

import SwiftUI

struct RecoverAccountView: View {
    @ObservedObject var coordinator: AuthCoordinator
    
    var body: some View {
        Text("Recover view")
        
        Button(action: {
            coordinator.goBack()
        }) {
            Text("Voltar")
        }
    }
}
