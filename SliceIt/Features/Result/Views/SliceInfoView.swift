//
//  SliceInfoView.swift
//  SliceIt
//
//  Created by Macbook Pro on 02/12/26.
//

import SwiftUI

struct SliceInfoView: View {
    let input: PartyPlanInput
    let slices: CalculationResult
    
    var body: some View {
        VStack{
            //adults Count
            HStack{
                GuestTitleView(guestImage: "😎",guestName: "\(input.adults) Adults \(input.appetiteLevel)")
                    .foregroundStyle(.gray)
                
                Spacer()
                
                Text("\(slices.SliceForAdults) Slices")
            }
            //kids Count
            HStack{
                GuestTitleView(guestImage: "🎈",guestName: "\(input.kids) Kids \(input.appetiteLevel)")
                    .foregroundStyle(.gray)
                
                Spacer()
                
                Text("\(slices.sliceForKids) Slices")
            }
            
            //insurence
            HStack{
                GuestTitleView(guestImage: "🎁",guestName: "Extra Slices")
                    .foregroundStyle(.gray)
                Spacer()
                
                Text("\(slices.extraSlices) Slices")
            }
        }
        
    }
}

//#Preview {
//    SliceInfoView(slices: CalculationResult(sliceForKids: 2, SliceForAdults: 2, totalSlices: 2))
//}
