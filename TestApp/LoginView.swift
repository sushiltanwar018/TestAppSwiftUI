//
//  LoginView.swift
//  TestApp
//
//  Created by Sushil Kumar1 on 18/03/26.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var vm: LoginViewModel
    @State private var showError = false

    var body: some View {
        VStack(spacing: 25) {

            Text("Login")
                .font(.largeTitle)
                .bold()

            TextField("Username", text: $vm.username)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)

            SecureField("Password", text: $vm.password)
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)

            Button(action: {
                if !vm.login() {
                    showError = true
                }
            }) {
                HStack {
                    Image(systemName: "lock.fill")
                    Text("Login")
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(LinearGradient(colors: [.blue, .purple],
                                           startPoint: .leading,
                                           endPoint: .trailing))
                .foregroundColor(.white)
                .cornerRadius(12)
                .shadow(radius: 5)
            }

            .alert("Invalid Credentials", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            }

        }
        .padding()
    }
}
