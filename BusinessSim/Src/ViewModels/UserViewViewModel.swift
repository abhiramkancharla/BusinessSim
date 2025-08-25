//
//  UserViewViewModel.swift
//  Econsim
//
//  Created by Abhiram Kancharla on 12/27/24.
//

import Foundation

class UserViewViewModel: ObservableObject {
    
    @Published var role: String = ""
    
    init() {}
    
    func select(target: String) {
        role = target
    }
}
