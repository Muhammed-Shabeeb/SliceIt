//
//  TotalSliceView.swift
//  SliceIt
//
//  Created by Macbook Pro on 02/12/26.
//
import SwiftUI

struct TotalSliceView: View {
    var totalSlices: Int = 0
    var body: some View {
        HStack{
            SectionHeaderView(sectionHeaderName: "Total Slices \nNeeded:")
             
            Text("\(totalSlices)")
                .foregroundStyle(.orange)
                .font(.largeTitle)
                .bold()
            
        }.padding()
        
    }
}

#Preview {
    TotalSliceView()
}
