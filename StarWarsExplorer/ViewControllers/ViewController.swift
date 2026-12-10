//
//  ViewController.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {

    
    private let viewModel = CharactersViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
           
        setupUI()
        setupConstraints()
        
        viewModel.loadCharacters()
        print(viewModel.numberOfCharacters())
        let character = viewModel.character(at: 0)
        
        print (character.name)
        print (character.height)
        
    }
    
    func setupUI() {
        view.backgroundColor = .systemBackground
        navigationItem.title = "Star Wars Explorer"
    }
    
    func setupConstraints() {
        
        
    }

}

