//
//  ContentView.swift
//  EventKitUiDemo
//
//  Created by Luiz Seibel on 26/09/24.
//

import SwiftUI

struct ContentView: View {
    
    @State var isPressed = false
    
    var body: some View {
        VStack {
            Button {
                isPressed.toggle()
            } label: {
                Text("Abrir sheet")
            }

        }
        .sheet(isPresented: $isPressed, content: {
            EventKitUiRepresentable()
        })
        .padding()
    }
}

#Preview {
    ContentView()
}
