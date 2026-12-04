//
//  GuestCountRow.swift
//  SliceIt
//
//  Created by Macbook Pro on 30/11/26.
//
import SwiftUI

struct GuestCountRow: View {
    
//    @Binding var kids: Int
//    @Binding var aduts: Int
    @Binding var count: Int
    var guestImage: String = "🎈"
    var guestName: String = "Kids"
    
    var body: some View {
        HStack{
            //Guest Count label
            GuestTitleView(guestImage: guestImage,guestName: guestName)
            Spacer()
            
            //Customstepper
            HStack{
                
                // '-' Button View
                Button {
                    if(count >= 1){
                        count -= 1
                    }
                    
                } label: {
                    Image(systemName: "minus")
                    
                        .font(.title3)
                        .bold()
                }.modifier(StepppertButtonModifier(buttonPosition: ButtonPosition.left))
                
                Text("\(count)")
                    .padding(8)
                    .font(.title)
                
                // '+' Button View
                
                Button {
                    count += 1
                } label: {
                    Image(systemName: "plus")
                        .font(.title3)
                        .bold()
                }.modifier(StepppertButtonModifier(buttonPosition: ButtonPosition.right))
                
            }
        }
        
    }
}



#Preview {
    GuestCountRow(count: .constant(2))
}
