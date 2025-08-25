//
//  ContentView.swift
//  BusinessSim
//
//  Created by Abhiram Kancharla on 1/20/25.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var userViewViewModel = UserViewViewModel()
    @StateObject var businessViewModel = BusinessModel()
    
    @State var displayGetStarted: Bool  = true
    @State var showDashboard: Bool = false
    @State var displayStep2: Bool = true // change to true
    @State var showingSheet: Bool = false // change to true
    @State var showHome: Bool = true
    
    @State var showCompanyEdit: Bool = false
    @State var showProductEdit: Bool = false
    
    @State var businessName: String = ""
    @State var productName: String = "Unselected"
    
    @State var canContinue: Bool = false
    
    var body: some View {
        
        ZStack {
            VStack {
                homeScreen
                if showDashboard {
                    DashboardView()
                        .environmentObject(businessViewModel)
                }
            }
            .padding()
            .onAppear {
                showingSheet = true
            }
            .sheet(isPresented: $showingSheet) {
                GetStartedSheet()
                    .presentationDetents([.large, .large])
                    .presentationDragIndicator(.automatic)
            }
        }
    }
    
    @ViewBuilder
    var homeScreen: some View {
        if showHome {
            NavigationView {
                VStack(spacing: -150) {
                    
                    if businessName == "" {
                        HomeButton(theme: .red, image: "brandRed", text: "Name your company", action: companyEdit)
                            .sheet(isPresented: $showCompanyEdit) {
                                companyEditorScreen
                                    .presentationDetents([.large, .large])
                                    .presentationDragIndicator(.visible)
                            }
                    } else {
                        HomeButton(theme: .deepBlue, image: "brand", text: "\(businessName)", action: companyEdit)
                            .sheet(isPresented: $showCompanyEdit) {
                                companyEditorScreen
                                    .presentationDetents([.large, .large])
                                    .presentationDragIndicator(.visible)
                            }
                    }
                    
                    if productName == "Unselected" {
                        HomeButton(theme: .red, image: "choseRed", text: "Pick your product", action: productEdit)
                            .sheet(isPresented: $showProductEdit) {
                                productEditorScreen
                                    .presentationDetents([.large, .large])
                                    .presentationDragIndicator(.visible)
                            }
                    } else {
                        HomeButton(theme: .deepBlue, image: "chose", text: "\(productName)", action: productEdit)
                            .sheet(isPresented: $showProductEdit) {
                                productEditorScreen
                                    .presentationDetents([.large, .large])
                                    .presentationDragIndicator(.visible)
                            }
                    }
                    
                    Button {
                        if canContinue {
                            showHome = false
                            showDashboard = true
                        }
                    } label: {
                        ZStack {
                            if canContinue {
                                RoundedRectangle(cornerRadius: 10)
                                    .foregroundColor(.blue)
                            } else {
                                RoundedRectangle(cornerRadius: 10)
                                    .foregroundColor(.gray.opacity(0.5))

                            }
                            Text("Continue")
                                .foregroundColor(.white)
                                .bold()
                        }
                    }
                    .frame(width: 360, height: 45)
                    .padding([.top], 150)
                }
                .navigationTitle("BusinessDay")
            }
            .navigationViewStyle(StackNavigationViewStyle())
        }
    }
    
    @ViewBuilder
    var companyEditorScreen: some View {
        NavigationView {
            VStack {
                Form {
                    Section {
                        Text("Company Name: ")
                        TextField("Type here", text: $businessName)
                    }
                    .padding()
                }
                .padding()
                
                Button {
                    businessViewModel.changeName(newName: businessName)
                    companyEdit()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(.blue)
                        
                        Text("Continue")
                            .foregroundColor(.white)
                            .bold()
                    }
                    .frame(width: 450, height: 40)
                    .padding()
                }
                .frame(width: 350, height: 40)
                .padding()

            }
            .navigationTitle("Pick your company")
        }
    }
    
    @ViewBuilder
    var productEditorScreen: some View {
        NavigationView {
            VStack {
                Form {
                    Section {
                        Text("Product:")
                        Picker("Select Product", selection: $productName) {
                            Text("Unselected").tag("Unselected")
                            Text("Pencil").tag("Pencil") // perf. competitive
                            Text("Energy").tag("Energy") // monopoly
                            Text("Pizza").tag("Pizza") // monop. competitive
                        }
                    }
                    .padding()
                }
                .padding()
                
                Button {
                    businessViewModel.changeProduct(newProduct: productName)
                    productEdit()
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .foregroundColor(.blue)
                        
                        Text("Continue")
                            .foregroundColor(.white)
                            .bold()
                    }
                    .frame(width: 450, height: 40)
                    .padding()
                }
                .frame(width: 350, height: 40)
                .padding()
            }
            .navigationTitle("Pick your product")
        }
    }
    
    func companyEdit() -> Void {
        showCompanyEdit.toggle()
    }
    
    func productEdit() -> Void {
        showProductEdit.toggle()
        canContinue = true
    }
}

#Preview {
    ContentView()
}
