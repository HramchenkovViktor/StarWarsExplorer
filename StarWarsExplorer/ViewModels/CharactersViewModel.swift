//
//  CharactersViewModel.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import Foundation

class CharactersViewModel {
    private var characters: [StarWorsCharacter] = []
    
    func loadCharacters() {
        characters = [
            StarWorsCharacter(
                        name: "Darth Vader",
                        height: "202",
                        mass: "136",
                        birthYear: "41.9BBY"
                    ),
            
            StarWorsCharacter(
                        name: "Luke Skywalker",
                        height: "172",
                        mass: "77",
                        birthYear: "19BBY"
                    ),
            
            StarWorsCharacter(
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
    func character(at index: Int) -> StarWorsCharacter {
        return characters[index]
    }
    
}
