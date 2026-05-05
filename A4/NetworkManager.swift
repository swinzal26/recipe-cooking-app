//
//  NetworkManager.swift
//  A3
//
//  Created by Swinzal Taneja on 02/05/26.
//

import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    private init() {}

    func fetchRecipes() async throws -> [Recipe] {
        guard let url = URL(string: "https://api.jsonbin.io/v3/b/64d033f18e4aa6225ecbcf9f?meta=false") else {
            throw URLError(.badURL)
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let recipes = try JSONDecoder().decode([Recipe].self, from: data)
        return recipes
    }
}
