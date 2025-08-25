//
//  BusinessModel.swift
//  BusinessSim
//
//  Created by Abhiram Kancharla on 1/20/25.
//

import Foundation

class BusinessModel: ObservableObject {
    
    @Published var name: String = ""
    @Published var product: String = ""
    
    init() {}
    
    func changeName(newName: String) {
        self.name = newName
    }
    
    func changeProduct(newProduct: String) {
        self.product = newProduct
    }
    
}
