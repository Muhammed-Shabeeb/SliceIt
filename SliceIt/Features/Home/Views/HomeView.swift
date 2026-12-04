//
//  ContentView.swift
//  SliceIt
//
//  Created by Macbook Pro on 24/11/26.
//

import SwiftUI

struct HomeView: View {
    @ObservedObject var appCoordinator: AppCoordinator
    
    var body: some View {
        VStack {
            HeaderView(title: "Pizza Party \nPlanner")
            
            //Empty card Details
            EmptyCardView(appCoordinator: appCoordinator)
            
        }.padding()
            .background(AppTheme.backgroungGradient)
        
    }
}

#Preview {
    HomeView(appCoordinator: AppCoordinator())
}
