//
//  CharactersResponse.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import Foundation

struct CharactersResponse: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [StarWarsCharacter]
}
