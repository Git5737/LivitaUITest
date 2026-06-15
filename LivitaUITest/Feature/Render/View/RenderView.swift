//
//  RenderView.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

struct RenderView: View {
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color(hex: "#F3F2F1")
                .ignoresSafeArea()
            
            buttonContainer
        }
    }
    
    private var buttonContainer: some View {
        VStack(spacing: 16){
            HStack{
                ActionButton(title: "Resize", icon: .resize)
                
                ActionButton(title: "Save", icon: .save)
            }
           
            
            Button(action: {
                print( "Regenerate button tapped")
            }) {
                HStack{
                    Image(.arrow)
                    
                    
                    Text("Regenerate")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(.white)
                }
                    .padding(14)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 40))
            }
        }
        .padding(.horizontal, 16)
    }
}

#Preview {
    RenderView()
}
