//
//  NetworkService.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//


import Foundation

class NetworkService {

    func fetchCharacters() async throws -> [StarWarsCharacter] {

        guard let url = URL(string: "https://swapi.dev/api/people/") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()

        let charactersResponse = try decoder.decode(
            CharactersResponse.self,
            from: data
        )

        return charactersResponse.results
    }
}
