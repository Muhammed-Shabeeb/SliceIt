//
//  AppetiteLevel.swift
//  SliceIt
//
//  Created by Macbook Pro on 03/12/26.
//

import Foundation

enum AppetiteLevel: String, CaseIterable, Identifiable, Hashable{
    var id: UUID {
        UUID()
    }
    
    case light = "Light"
    case average = "Average"
    case hungry = "Hungry"
    
    var adultsSlice: Int{
        switch self{
        case .light:
            return 4
        case .average:
            return 6
        case .hungry:
            return 8
        }
    }
    
    var kidsSlice: Int{
        switch self{
        case .light:
            return 2
        case .average:
            return 4
        case .hungry:
            return 6
        }
    }
    
}
