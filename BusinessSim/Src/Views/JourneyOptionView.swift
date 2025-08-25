//
//  JourneyOptionView.swift
//  Econsim
//
//  Created by Abhiram Kancharla on 12/29/24.
//

import SwiftUI

struct JourneyOptionView: View {
    
    let logoName: String
    let text: String
    let borderColor: Color
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10)
                .foregroundColor(.orange)
                .opacity(0.05)
                .border(borderColor, width: 3)
                .cornerRadius(5)
            
            VStack {
                Image(systemName: logoName)
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .padding()
                
                Text(text)
                    .foregroundColor(.white)
                    .bold()
            }
        }
    }
}

#Preview {
    JourneyOptionView(logoName: "globe", text: "Default", borderColor: .clear)
}
