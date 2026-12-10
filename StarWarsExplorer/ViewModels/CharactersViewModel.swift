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
    
    
    func loadCharacters() async throws {
        let receivedCharacters = try await networkService.fetchCharacters()
        
        characters = receivedCharacters
    }
    func numberOfCharacters() -> Int {
        return characters.count
    }
    func character(at index: Int) -> StarWarsCharacter {
        return characters[index]
    }
    
}
