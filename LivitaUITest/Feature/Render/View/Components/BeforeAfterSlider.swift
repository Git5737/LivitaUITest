//
//  BeforeAfterSlider.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

struct BeforeAfterSlider: View {
    let beforeImage: String
    let afterImage: String
    
    @State private var sliderPercentage: CGFloat = 0.5
    
    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Image(afterImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipped()

                Image(beforeImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width, height: geo.size.height)
                    .clipped()
                    .mask(alignment: .leading) {
                        Rectangle()
                            .frame(width: geo.size.width * sliderPercentage)
                    }
                
                sliderHandle
                    .position(x: geo.size.width * sliderPercentage, y: geo.size.height / 2)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let newPercentage = value.location.x / geo.size.width
                                self.sliderPercentage = min(max(newPercentage, 0), 1)
                            }
                    )
            }
            .overlay(alignment: .top) {
                LinearGradient(
                    colors: [
                        Color.black.opacity(0.3),
                        Color.clear
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 55)
            }
            .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .overlay(alignment: .top) {
            HStack {
                labelTag(title: "Before")
                
                Spacer()
                
                labelTag(title: "After")
            }
            .padding(.top, 16)
            .padding(.leading, 16)
            .padding(.trailing, 13)
        }
    }
    
    
    private var sliderHandle: some View {
        ZStack {
            Rectangle()
                .fill(Color.white)
                .frame(width: 4)
            
            Circle()
                .fill(Color.white)
                .frame(width: 44, height: 44)
                .shadow(color: .black.opacity(0.25), radius: 2, x: 0, y: 4)
                .overlay(
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.system(size: 20, weight: .regular))
                        .foregroundColor(.black)
                        .rotationEffect(.degrees(90))
                )
        }
    }
    
    private func labelTag(title: String) -> some View {
        Text(title)
            .font(.system(size: 14, weight: .semibold))
            .foregroundColor(.black)
            .tracking(-0.45)
            .frame(width: 56, height: 26) 
            .background(Color(hex: "#FFFFFF").opacity(0.8))
            .background(.regularMaterial)
            .clipShape(Capsule())
    }
}

#Preview {
    BeforeAfterSlider(beforeImage: "before", afterImage: "after")
        .frame(height: 400)
        .padding()
}
