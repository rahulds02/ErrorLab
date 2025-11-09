//
//  UsersView.swift
//  ErrorLab
//
//  Created by Rahul Sharma 
//


import SwiftUI

struct UsersView: View {
  @StateObject private var viewModel: UsersViewModel
  
  init(networkService: NetworkService) {
    _viewModel = StateObject(wrappedValue: UsersViewModel(networkService: networkService))
  }
  
  var body: some View {
    NavigationView {
      List(viewModel.users) { user in
        VStack(alignment: .leading, spacing: 8) {
          Text(user.name).font(.headline)
          Text("Email: \(user.email)").font(.subheadline)
          Text("City: \(user.address.city)").font(.subheadline)
          Text("Company: \(user.company.name)").font(.subheadline)
        }
        .padding(.vertical, 8)
      }
      .navigationTitle("Users")
      .onAppear {
        Task {
          await viewModel.loadUsers()
        }
      }
    }
  }  
}
