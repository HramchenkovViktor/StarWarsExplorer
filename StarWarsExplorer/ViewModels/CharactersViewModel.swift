//
//  CharactersViewModel.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import Foundation

class CharactersViewModel {
    private var characters: [StarWarsCharacter] = []
    private let networkService  = NetworkService()
    private(set) var state: ViewState = .idle
    
    func loadCharacters() async throws {
        state = .loading
        do {
            let receivedCharacters = try await networkService.fetchCharacters()
            characters = receivedCharacters
            state = .success
        } catch {
            state = .failure(error.localizedDescription)
            throw error
        }
    }
    func numberOfCharacters() -> Int {
        return characters.count
    }
    func character(at index: Int) -> StarWarsCharacter {
        return characters[index]
    }
    
}
