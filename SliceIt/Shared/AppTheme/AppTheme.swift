//
//  AppTheme.swift
//  SliceIt
//
//  Created by Macbook Pro on 27/11/26.
//


import SwiftUI

enum AppTheme{
    
    enum Spacing{
        static let extraSmall: CGFloat = 8
        static let small: CGFloat = 16
        static let medium: CGFloat = 24
        static let large: CGFloat = 32
        static let extraLarge: CGFloat = 40
    }
    
    enum CornerRadius{
        static let card: CGFloat = 20
    }
    
    static let backgroungGradient = LinearGradient(colors: [.orange,.red,.pink], startPoint: .topLeading, endPoint: .bottomTrailing)
    
}

