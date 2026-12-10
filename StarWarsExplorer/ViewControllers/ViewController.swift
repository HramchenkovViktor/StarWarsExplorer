//
//  ViewController.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import UIKit
import SnapKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        setupUI()
        setupConstraints()
    }
    
    func setupUI() {
        view.backgroundColor = .systemBackground
        navigationItem.title = "Star Wars Explorer"
    }
    
    func setupConstraints() {
        
    }

}

