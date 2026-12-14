//
//  StarWarsCharacter.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import Foundation



struct StarWarsCharacter: Codable {
    let name: String
    let height: String
    let mass: String
    let birthYear: String
    let url: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case height
        case mass
        case birthYear = "birth_year"
        case url
    }
    var id: String? {
        guard let characterURL = URL(string: url) else {
            return nil
        }
        return characterURL.lastPathComponent
    }
    var imageURL: URL? {
        guard let characterID = id else {
            return nil
        }

        return URL(string: "https://starwarsgallery.netlify.app/assets/people/\(characterID).jpg")
    }
}

