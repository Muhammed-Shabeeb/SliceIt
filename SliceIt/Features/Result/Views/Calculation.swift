//
//  CalculateResult.swift
//  SliceIt
//
//  Created by Macbook Pro on 02/12/26.
//

import Foundation


struct Calculation{
    var largePizzaSlice: Int = 10
    var mediumPizzaSlice: Int = 6
    var smallPizzaSlice: Int = 4
    
    static func CalculationSlices(input: PartyPlanInput) -> CalculationResult {
        
        let kids = input.kids
        let adults = input.adults
        let appetiteLevel = input.appetiteLevel
        
        let sliceForKids = kids * appetiteLevel.kidsSlice
        let sliceForAdults = adults * appetiteLevel.adultsSlice
        
        var totalSlice = sliceForKids + sliceForAdults
        var extraSlices = 0
        
        //Add Extra Slices
        if(input.addExtraSlices){
            extraSlices = Int (Double(totalSlice) * 0.15)
            totalSlice = totalSlice + extraSlices
        }
        
        
        return CalculationResult(sliceForKids: sliceForKids, SliceForAdults: sliceForAdults, totalSlices: totalSlice, extraSlices: extraSlices)
    }
}


struct CalculationResult{
    var sliceForKids: Int
    var SliceForAdults: Int
    var totalSlices: Int
    var extraSlices: Int
}


