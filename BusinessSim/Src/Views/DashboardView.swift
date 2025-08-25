//
//  DashboardView.swift
//  BusinessSim
//
//  Created by Abhiram Kancharla on 1/20/25.
//

import SwiftUI

struct DashboardView: View {
    
    private var businessName: String = "Apple"
    private var productName: String = "Pizza"
    
    var body: some View {
        
        NavigationView {
            ZStack {
                Color.customWhite.ignoresSafeArea(edges: .all)
                    .zIndex(0)
                VStack {
                    VStack {
                        HStack {
                            Text("Dashboard")
                                .font(.title2)  
                                .foregroundColor(.gray)
                                .offset(x: 3)
                                .padding()
                            Spacer()
                        }
                    }
                    
                    Spacer()
                    
                    VStack {
                        HStack {
                            // Revenue
                            CardOptionView(logoName: "dollarsign.circle.fill", text: "Revenue", borderColor: .green.opacity(0.05), bgColor: .green, txtColor: .green)
                                .frame(width: 150, height: 150)
                                .padding()
                            
                            // Costs
                            CardOptionView(logoName: "creditcard.fill", text: "Expenses", borderColor: .red.opacity(0.05), bgColor: .red, txtColor: .red)
                                .frame(width: 150, height: 150)
                                .padding()
                        }
                        .padding()
                        
                        HStack {
                            // Info
                            CardOptionView(logoName: "info", text: "Info", borderColor: .blue.opacity(0.05), bgColor: .blue, txtColor: .blue)
                                .frame(width: 150, height: 150)
                                .padding()
                            
                            // Product
                            CardOptionView(logoName: "shippingbox.fill", text: "Product", borderColor: .brown.opacity(0.05), bgColor: .brown, txtColor: .brown)
                                .frame(width: 150, height: 150)
                                .padding()
                        }
                        .padding()
                    }
                    .padding()
                    .border(.blue)
                    
                    Spacer()
                    Spacer()
                    
                }
                .navigationTitle(businessName)
                .border(.blue)
                .frame(maxWidth: 400, maxHeight: 10)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    DashboardView()
}
