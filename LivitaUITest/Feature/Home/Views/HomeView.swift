//
//  ContentView.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var selectedTab: Tab = .tools

    var body: some View {
        ZStack(alignment: .bottom) {
            Color(hex: "#F3F2F1")
                .ignoresSafeArea()
            
            VStack {
                navBar
                    .padding(.leading, 10)
                    .padding(.trailing, 6)
                
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(viewModel.tools) { tool in
                            ToolCardView(tool: tool)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 12)
                }
            }
            
            FloatingTabBar(selectedTab: $selectedTab)
        }
    }
    
    private var navBar: some View {
         HStack {
             Button(action: {
                 print("GET PRO tapped")
             }) {
                 Text("GET PRO")
                     .font(.system(size: 14, weight: .bold))
                     .kerning(-0.07)
                     .foregroundColor(.white)
                     .padding(.horizontal, 16)
                     .padding(.vertical, 8)
                     .background(
                         LinearGradient(
                            gradient: Gradient(colors: [Color(hex: "FE9448"), Color(hex: "B57BFF"), Color(hex: "6981FF")]),
                             startPoint: .leading,
                             endPoint: .trailing
                         )
                     )
                     .clipShape(Capsule())
                     .frame(width: 106, height: 44)
             }
             
             Spacer()
             
             Button(action: {
                 print("Profile tapped")
             }) {
                 Image(systemName: "person.crop.circle")
                     .resizable()
                     .scaledToFit()
                     .frame(width: 24, height: 24)
                     .frame(width: 44, height: 44)
                     .foregroundColor(.gray)
             }
         }
     }
}

#Preview {
    HomeView()
}
