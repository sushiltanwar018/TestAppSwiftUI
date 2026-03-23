//
//  TestAppApp.swift
//  TestApp
//
//  Created by Sushil Kumar1 on 18/03/26.
//

import SwiftUI

@main
struct TestAppApp: App {
    @StateObject var loginVM = LoginViewModel()

    var body: some Scene {
        WindowGroup {
            if loginVM.isLoggedIn {
                DashboardView()
                    .environmentObject(loginVM)
            } else {
                LoginView()
                    .environmentObject(loginVM)
            }
        }
    }
}

