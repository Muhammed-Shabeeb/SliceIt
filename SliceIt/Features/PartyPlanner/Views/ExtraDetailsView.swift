//
//  ExtraDetailsView.swift
//  SliceIt
//
//  Created by Macbook Pro on 01/12/26.
//
import SwiftUI

struct ExtraDetailsView: View {
    @Binding var addExtraSlices: Bool
    var body: some View {
        VStack{
            SectionHeaderView(sectionHeaderName: "Extra Details")
            HStack{
                Toggle(isOn: $addExtraSlices) {
                    Text("🎁 Add Extra Slices?")
                        .bold()
                    
                }.tint(.orange)
            }
        }
        
    }
}

