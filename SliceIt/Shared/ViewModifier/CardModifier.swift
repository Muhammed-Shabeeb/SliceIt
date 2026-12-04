//
//  CardModifier.swift
//  SliceIt
//
//  Created by Macbook Pro on 27/11/26.
//


import SwiftUI

struct CardModifier: ViewModifier{
    func body(content: Content) -> some View {
        content
            .padding(.top)
            .frame(maxWidth: .infinity)
            .background(RoundedRectangle(
                cornerRadius: AppTheme.CornerRadius.card)
                .fill(.text)
            )
    }
}
