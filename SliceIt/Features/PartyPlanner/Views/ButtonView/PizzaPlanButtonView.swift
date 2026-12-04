//
//  PizzaPlanButtonView.swift
//  SliceIt
//
//  Created by Macbook Pro on 01/12/26.
//

import SwiftUI

struct PizzaPlanButtonView: View {
    let showResultView: () -> Void
    var body: some View {
        
        Button {
            showResultView()
        } label: {
            Text("See My Pizza Plan")
            
        }.buttonStyle(ButtonModifier())
    }
}

#Preview {
    PizzaPlanButtonView{}    
}
