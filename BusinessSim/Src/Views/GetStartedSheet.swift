//
//  GetStartedSheet.swift
//  BusinessSim
//
//  Created by Abhiram Kancharla on 1/23/25.
//

import SwiftUI

struct GetStartedSheet: View {
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Image("MainLogo")
                .resizable()
                .renderingMode(.template)
                .foregroundColor(.deepBlue)
                .frame(width: 250, height: 230)
                .offset(y: 55)
                .padding()
            
            Text("Economics")
                .foregroundColor(.deepBlue)
                .font(.system(size: 50))
                .bold()
                .offset(y: 50)
                .padding()
            
            Text("Dive into the digital economics era")
                .foregroundColor(.gray)
                .padding()
                .multilineTextAlignment(.center)
                .font(.system(size: 17))
                .fontWeight(.bold)
                .padding()
            
            Text("Learn the concepts of Microeconomics through an interactive business simulation")
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
                .font(.system(size: 17))
                .padding()
                .frame(maxWidth: 400, maxHeight: 100)
            
            Button {
                // Action
                dismiss()
            } label: {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .foregroundColor(.blue)
                    
                    Text("Get Started")
                        .foregroundColor(.white)
                        .bold()
                }
            }
            .frame(width: 350, height: 45)
            .offset(y: 30)
        }
        .frame(height: 600)
        .offset(y: -50)
    }
}

#Preview {
    GetStartedSheet()
}
