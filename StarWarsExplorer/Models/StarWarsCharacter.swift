//
//  StarWarsCharacter.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import Foundation
import SnapKit


struct StarWarsCharacter: Codable {
    let name: String
    let height: String
    let mass: String
    let birthYear: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case height
        case mass
        case birthYear = "birth_year"
    }
}
