//
//  AppCoordinator.swift
//  SliceIt
//
//  Created by Macbook Pro on 24/11/26.
//

import SwiftUI
import Combine


enum AppRoute: Hashable{
    case partyplaner
    case result(PartyPlanInput)
}

class AppCoordinator: ObservableObject{
    @Published var path = NavigationPath()
    
    func openPartyPlanner(){
        path.append(AppRoute.partyplaner)
    }
    
    func openResultView(input: PartyPlanInput){
        path.append(AppRoute.result(input))
    }
    
    func saveAndReturnHome(){
        path = NavigationPath()
        
    }
}
