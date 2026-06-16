//
//  RenderView.swift
//  LivitaUITest
//
//  Created by mac on 15.06.2026.
//

import SwiftUI

struct RenderView: View {
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Color(hex: "#F3F2F1")
                .ignoresSafeArea()
            
            VStack {
                BeforeAfterSlider(beforeImage: "before", afterImage: "after")
                    .frame(height: 436)
                    .padding(.top, 48)
                    .padding(.horizontal, 16)
                
                Spacer()
                
                buttonContainer
            }
        }
        .alert(isPresented: $showAlert) {
            Alert(
                title: Text("Mock Action"),
                message: Text(alertMessage),
                dismissButton: .default(Text("OK"))
            )
        }
    }
    
    private var buttonContainer: some View {
        VStack(spacing: 16){
            HStack{
                ActionButton(title: "Resize", icon: .resize) {
                    alertMessage = "Resize screen will open soon"
                    showAlert = true
                }
                
                ActionButton(title: "Save", icon: .save) {
                    alertMessage = "Image successfully saved to gallery!"
                    showAlert = true
                }
            }
            
            Button(action: {
                alertMessage = "Regenerate action triggered!"
                showAlert = true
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
