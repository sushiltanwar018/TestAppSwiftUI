//
//  UserDefaultsManager.swift
//  TestApp
//
//  Created by Sushil Kumar1 on 18/03/26.
//

import Foundation

class UserDefaultsManager {
    static let shared = UserDefaultsManager()

    private let isLoggedInKey = "isLoggedIn"

    func saveLoginState(_ value: Bool) {
        UserDefaults.standard.set(value, forKey: isLoggedInKey)
    }

    func getLoginState() -> Bool {
        UserDefaults.standard.bool(forKey: isLoggedInKey)
    }

    func clear() {
        UserDefaults.standard.removeObject(forKey: isLoggedInKey)
    }
}
