//
//  ButtonModifier.swift
//  SliceIt
//
//  Created by Macbook Pro on 01/12/26.
//

import SwiftUI

struct ButtonModifier: ButtonStyle{
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding()
            .foregroundStyle(.white)
            .background(Capsule()
                .fill(LinearGradient(colors: [.red,.orange,.pink], startPoint: .topLeading, endPoint: .bottomLeading)))
            .shadow(radius: 1)
            .scaleEffect(configuration.isPressed ? 0.8 : 1)
            .animation(.spring, value: configuration.isPressed ? 0.8 : 1)
        
    }
}
