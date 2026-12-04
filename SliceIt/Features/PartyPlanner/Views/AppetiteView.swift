//
//  AppetiteView.swift
//  SliceIt
//
//  Created by Macbook Pro on 01/12/26.
//
import SwiftUI

struct AppetiteView: View {
    @Binding var appetiteLevel: AppetiteLevel
    var body: some View {
        VStack{
            SectionHeaderView(sectionHeaderName: "Appetite Level")
            HStack{
                Picker("Appetite Level", selection: $appetiteLevel) {
                    ForEach (AppetiteLevel.allCases) { item in
                        
                        Text(item.rawValue).tag(item)
                    }
                    
                }.pickerStyle(.segmented)
            }
            
        }.padding()
    }
}

