//
//  PartyPlannerView.swift
//  SliceIt
//
//  Created by Macbook Pro on 24/11/26.
//

import SwiftUI

struct PartyPlannerView: View {
    @ObservedObject var appCoordinator: AppCoordinator
    @State var input = PartyPlanInput(kids: 2, adults: 2, appetiteLevel: .average, addExtraSlices: false)
    
    var body: some View {
        VStack{
            //Header View
            HeaderView(title: "Pizza Party Planner")
            
            Spacer()
            
            VStack{
                SectionHeaderView(sectionHeaderName: "Who's Coming?")
                
                //Guest count View
                //kids
                GuestCountRow(count: $input.kids)
                
                Divider()
                
                //adults
                GuestCountRow(count: $input.adults ,guestImage: "🙍", guestName: "Adults")
                Divider()
                
                //Appetite Level view
                AppetiteView(appetiteLevel: $input.appetiteLevel)
                Divider()
                
                //Extra Detail View
                ExtraDetailsView(addExtraSlices: $input.addExtraSlices)
                
            }.padding()
                .modifier(CardModifier())
            
            Spacer()
            
            //See My Pizza plan Button View
            PizzaPlanButtonView{
                appCoordinator.openResultView(input: input)
            }
            
                
            
        }.padding()
            .background(AppTheme.backgroungGradient)
    }
    
    
}



#Preview {
    PartyPlannerView(appCoordinator: AppCoordinator())
}
