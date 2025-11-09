//
//  ErrorLabApp.swift
//  ErrorLab
//
//  Created by Rahul Sharma on 09/11/25.
//

import SwiftUI

@main
struct ErrorLabApp: App {
    var body: some Scene {
        WindowGroup {
            UsersView(networkService: DefaultNetworkManager())
        }
    }
}
