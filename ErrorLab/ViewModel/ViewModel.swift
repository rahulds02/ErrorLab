//
//  ViewModel.swift
//  ErrorLab
//
//  Created by Rahul Sharma
//

import Foundation

@MainActor
class UsersViewModel: ObservableObject {
  @Published var users: [User] = []

  private let networkService: NetworkService

  init(networkService: NetworkService) {
    self.networkService = networkService
  }

  func loadUsers() async {
    users = (try? await networkService.fetchUsers()) ?? []
  }
}
