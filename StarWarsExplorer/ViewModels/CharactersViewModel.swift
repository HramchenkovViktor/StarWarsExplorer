//
//  CharactersViewModel.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import Foundation

class CharactersViewModel {
    private var characters: [StarWarsCharacter] = []
    
    func loadCharacters() {
        characters = [
            StarWarsCharacter(
                        name: "Darth Vader",
                        height: "202",
                        mass: "136",
                        birthYear: "41.9BBY"
                    ),
            
            StarWarsCharacter(
                        name: "Luke Skywalker",
                        height: "172",
                        mass: "77",
                        birthYear: "19BBY"
                    ),
            
            StarWarsCharacter(
                        name: "Yoda",
                        height: "66",
                        mass: "17",
                        birthYear: "896BBY"
                    )
                ]
    }
    func numberOfCharacters() -> Int {
        return characters.count
    }
    func character(at index: Int) -> StarWarsCharacter {
        return characters[index]
    }
    
}
