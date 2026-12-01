//
//  GuestTitleView.swift
//  SliceIt
//
//  Created by Macbook Pro on 30/11/26.
//

import SwiftUI

struct GuestTitleView: View {
    var guestImage: String = "🎈"
    var guestName: String = "kids"
    
    var body: some View {
        HStack{
            Text(guestImage)
                .font(.largeTitle)
            Text(guestName)
                .font(.title)
        }
    }
}


#Preview {
    GuestTitleView()
}
