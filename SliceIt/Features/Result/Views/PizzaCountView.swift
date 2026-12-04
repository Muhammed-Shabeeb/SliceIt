//
//  PizzaCountView.swift
//  SliceIt
//
//  Created by Macbook Pro on 02/12/26.
//
import SwiftUI

struct PizzaCountView: View {
    var pizzaType: PizzaType = .medium
    var size: CGSize{
        switch pizzaType{
         
        case .small:
            return CGSize(width: 24.0, height: 24.0)
        case .medium:
            return CGSize(width: 44.0, height: 44.0)
        case .large:
          return  CGSize(width: 64.0, height: 64.0)
        }
    }
    
    
    var body: some View {
        VStack{
            Image(.pizzaFull)
                .resizable()
                .frame(width: size.width,height: size.height)
            Text("3 Large")
        }
        
    }
}

#Preview {
    PizzaCountView()
}
