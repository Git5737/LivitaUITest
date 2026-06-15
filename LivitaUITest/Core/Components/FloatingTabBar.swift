//
//  FloatingTabBar.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

enum Tab {
    case tools, gallery, discover
}

struct FloatingTabBar: View {
    @Binding var selectedTab: Tab
    
    var body: some View {
        HStack {
            Spacer()
            
            TabBarButton(
                iconName: "sparkles",
                title: "Tools",
                isSelected: selectedTab == .tools
            ) {
                selectedTab = .tools
            }
            
            Spacer()
            
            TabBarButton(
                iconName: "photo.on.rectangle",
                title: "Gallery",
                isSelected: selectedTab == .gallery,
            ) {
                    selectedTab = .gallery
            }
            
            Spacer()
            
            TabBarButton(
                iconName: "safari.fill",
                title: "Discover",
                isSelected: selectedTab == .discover,
            ) {
                    selectedTab = .discover
            }
            
            Spacer()
        }
        .padding(.vertical, 6)
        .background(Color.white)
        .clipShape(Capsule())
        .shadow(color: Color.black.opacity(0.04), radius: 4, x: 2, y: 2)
        .padding(.horizontal, 16)
    }
}

struct TabBarButton: View {
    let iconName: String
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: iconName)
                    .font(.system(size: 24))
                
                Text(title)
                    .font(.system(size: 10, weight: isSelected ? .semibold : .regular))
            }
            .foregroundColor(isSelected ? .black : Color(hex: "ADACB1"))
            .frame(width: 75, height: 50)
        }
    }
}

#Preview {
    FloatingTabBar(selectedTab: .constant(.tools))
}
