//
//  HomeButton.swift
//  BusinessSim
//
//  Created by Abhiram Kancharla on 1/23/25.
//

import SwiftUI

struct HomeButton: View {
    
    let theme: Color
    let image: String
    let text: String
    let action: () -> Void
    
    var body: some View {
        Button {
            // Action
            action()
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .frame(width: 600, height: 225)
                    .foregroundStyle(theme.opacity(0.7))
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(theme.opacity(0.8), lineWidth: 4)
                            .foregroundStyle(theme)
                    )
                VStack {
                    Image(image)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .padding([.top], 180)
                        .padding([.leading], 50)
                        .frame(width: 300, height: 300)
                    Text(text)
                        .padding([.bottom], 150)
                        .padding([.trailing], 375)
                        .font(.title2)
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    HomeButton(theme: .deepBlue, image: "chose", text: "Pick your business", action: {})
}
