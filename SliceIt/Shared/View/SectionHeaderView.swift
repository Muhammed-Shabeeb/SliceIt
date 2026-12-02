//
//  SectionHeaderView.swift
//  SliceIt
//
//  Created by Macbook Pro on 01/12/26.
//
import SwiftUI

struct SectionHeaderView: View {
    var sectionHeaderName: String
    
    var body: some View {
        HStack{
            Text(sectionHeaderName)
                .font(.title2)
                .bold()
            Spacer()
        }.padding()
        
    }
}


