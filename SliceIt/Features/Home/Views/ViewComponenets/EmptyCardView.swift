//
//  EmptyCardView.swift
//  SliceIt
//
//  Created by Macbook Pro on 27/11/26.
//

import SwiftUI

struct EmptyCardView: View {
    @ObservedObject var appCoordinator: AppCoordinator
    var body: some View {
        VStack(spacing: AppTheme.Spacing.medium){
            
            Text("No Saved Plans")
                .font(.title2)
                .bold()
            Text("Get started by adding \na new pizza party plan")
            
            
            //Add new plan button
            Button {
                appCoordinator.openPartyPlanner()
            } label: {
                HStack{
                    Image(systemName: "plus")
                    Text("Add New Plan")
                }
            }.padding()
                .buttonStyle(ButtonModifier())
            
            Spacer()
          
        }.padding()
        .modifier(CardModifier())
    }
}

#Preview {
    EmptyCardView(appCoordinator: AppCoordinator())
}
