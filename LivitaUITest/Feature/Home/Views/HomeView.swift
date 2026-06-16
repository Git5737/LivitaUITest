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
    
    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {
        NavigationStack {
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
                                NavigationLink(destination: RenderView()) {
                                    ToolCardView(tool: tool)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 100)
                        .padding(.top, 12)
                    }
                    .overlay(alignment: .bottom) {
                        LinearGradient(
                            colors: [Color(hex: "#F3F2F1").opacity(0), Color(hex: "#F3F2F1")],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .frame(height: 34)
                        .allowsHitTesting(false)
                    }
                    .ignoresSafeArea(edges: .bottom)
                }
                
                FloatingTabBar(selectedTab: $selectedTab)
            }
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Mock Action"),
                    message: Text(alertMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
    
    private var navBar: some View {
         HStack {
             Button(action: {
                 alertMessage = "GET PRO subscription screen will open soon!"
                 showAlert = true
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
             }
             .frame(width: 106, height: 44)
             
             Spacer()
             
             Button(action: {
                 alertMessage = "User Profile settings tapped!"
                 showAlert = true
             }) {
                 Image(systemName: "person.crop.circle")
                     .resizable()
                     .scaledToFit()
                     .frame(width: 24, height: 24)
                     .foregroundColor(.gray)
             }
             .frame(width: 44, height: 44)
         }
     }
}

#Preview {
    HomeView()
}
