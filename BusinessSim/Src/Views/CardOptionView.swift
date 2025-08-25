//
//  CardOptionView.swift
//  BusinessSim
//
//  Created by Abhiram Kancharla on 1/20/25.
//

import SwiftUI

struct CardOptionView: View {
    
    let logoName: String
    let text: String
    let borderColor: Color
    let bgColor: Color
    let txtColor: Color
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .foregroundColor(bgColor)
                .opacity(0.05)
                .border(borderColor, width: 3)
                .cornerRadius(5)
                .shadow(color: Color.white.opacity(0.8), radius: 10, x: 5, y: 5)
                .shadow(color: Color.black.opacity(0.3), radius: 10, x: -5, y: -5)
            
            VStack {
                Image(systemName: logoName)
                    .foregroundStyle(txtColor)
                    .font(.largeTitle)
                    .padding()
                
                Text(text)
                    .foregroundStyle(txtColor)
                    .bold()
                    .padding()
            }
        }
    }
}

#Preview {
    CardOptionView(logoName: "globe", text: "None", borderColor: .orange, bgColor: .orange, txtColor: .orange)
}
