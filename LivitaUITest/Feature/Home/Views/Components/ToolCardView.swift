//
//  ToolCardView.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

struct ToolCardView: View {
   let tool: ToolCard
    
    var body: some View {
        VStack(spacing: 8) {
            Image(tool.imageName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 129)
                .clipped()
                .clipShape(RoundedRectangle(cornerRadius: 20))
            
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(tool.title)
                        .font(.system(size: 16, weight: .semibold))
                        .lineSpacing(8)
                        .foregroundColor(.black)
                    
                    
                    Text(tool.subtitle)
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(hex: "#8A8A8E"))
                        .tracking(-0.06)
                        .lineSpacing(8)
                        .lineLimit(2)
                }
                
                Spacer()
                
                Button(action: {
                    print("\(tool.title) tapped")
                }) {
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.white)
                        .frame(width: 49, height: 32)
                        .background(Color.black)
                        .clipShape(Capsule())
                }
            }
        }
        .padding(12)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color(hex: "#F3F2F1"), lineWidth: 1)
        )
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        
        ToolCardView(tool: ToolCard(
            title: "Sketch to Render",
            subtitle: "Refresh your space with a new\ninterior look",
            imageName: "roomSketch"
        ))
        .padding(.horizontal, 16)
    }
}
