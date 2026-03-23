//
//  DashboardView.swift
//  TestApp
//
//  Created by Sushil Kumar1 on 18/03/26.
//

import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var vm: LoginViewModel

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {

                NavigationLink {
                    WebView(url: URL(string: "https://www.facebook.com")!)
                } label: {
                    DashboardButton(title: "Facebook",
                                    icon: "f.circle.fill",
                                    color: .blue)
                }

                NavigationLink {
                    WebView(url: URL(string: "https://eejt.fa.em3.oraclecloud.com")!)
                } label: {
                    DashboardButton(title: "Web App",
                                    icon: "globe",
                                    color: .green)
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Dashboard")
            .toolbar {
                Button("Logout") {
                    vm.logout()
                }
            }
        }
    }
}

struct DashboardButton: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.title)
            Text(title)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(color.opacity(0.8))
        .foregroundColor(.white)
        .cornerRadius(15)
        .shadow(radius: 4)
    }
}
