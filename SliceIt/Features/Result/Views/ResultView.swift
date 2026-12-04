//
//  ResultView.swift
//  SliceIt
//
//  Created by Macbook Pro on 24/11/26.
//

import SwiftUI

enum PizzaType{
    case small
    case medium
    case large
}

struct ResultView: View {
    @ObservedObject var appCoordinator: AppCoordinator
    @State var input: PartyPlanInput
    
    var result: CalculationResult{
        Calculation.CalculationSlices(input: input)
    }
    
    var body: some View {
        VStack{
            HeaderView(title: "The Math Is Done!")
            Spacer()
            VStack{
                //Total slice View
                TotalSliceView(totalSlices: result.totalSlices)
                
                //PizzaCountRow
                HStack(alignment: .center){

                    PizzaCountView(pizzaType: .large)
                    
                    Text("+")
                        .font(.title)
                        .bold()
                    
                    PizzaCountView(pizzaType: .medium)
                    
                }
                Divider()
                
                SliceInfoView(input: input, slices: result)
                
            
            }.padding()
            .modifier(CardModifier())
            
            
            Spacer()
            
            Button {
                appCoordinator.saveAndReturnHome()
            } label: {
                Text("Save My Plan")
            }.buttonStyle(ButtonModifier())
            
        }.padding()
            .background(AppTheme.backgroungGradient)
    }
}



#Preview {
    ResultView(appCoordinator: AppCoordinator(), input: PartyPlanInput(kids: 2, adults: 2, appetiteLevel: .average, addExtraSlices: false))
}
