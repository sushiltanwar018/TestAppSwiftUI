//
//  LoginViewModel.swift
//  TestApp
//
//  Created by Sushil Kumar1 on 18/03/26.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject {
    @Published var username = ""
    @Published var password = ""
    @Published var isLoggedIn = false

    private let validUser = "Admin"
    private let validPass = "1234"

    init() {
        isLoggedIn = UserDefaultsManager.shared.getLoginState()
    }

    func login() -> Bool {
        if username == validUser && password == validPass {
            isLoggedIn = true
            UserDefaultsManager.shared.saveLoginState(true)
            return true
        }
        return false
    }

    func logout() {
        isLoggedIn = false
        password = ""
        UserDefaultsManager.shared.clear()
    }
}
