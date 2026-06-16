//
//  ActionButton.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

struct ActionButton: View {
    let title: String
    let icon: ImageResource
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack{
                Image(icon)
                    .foregroundStyle(.black)
                
                
                Text(title)
                    .font(.system(size: 14, weight: .medium))
                    .tracking(-0.06)
                    .lineSpacing(6)
                    .foregroundStyle(.black)
                    
            }
                .padding(14)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 40))
                .overlay(
                    RoundedRectangle(cornerRadius: 40)
                        .stroke(Color(hex: "#CECED0"), lineWidth: 1)
                )
        }
    }
}

#Preview {
    ActionButton(title: "Save", icon: .save) {
        print("button tapped")
    }
}
