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
    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 12
        layout.minimumInteritemSpacing = 12
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .systemGray5
        return collectionView
    }()
    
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
        
        collectionView.reloadData()
        
        
        
    }
    
    func setupUI() {
        view.backgroundColor = .systemBackground
        navigationItem.title = "Star Wars Explorer"
        
        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.register(CharacterCell.self, forCellWithReuseIdentifier: CharacterCell.identifier)
        collectionView.dataSource = self
        
    }
    
    func setupConstraints() {
        collectionView.snp.makeConstraints {
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            $0.leading.trailing.equalToSuperview().inset(16)
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
        
    }

}

extension ViewController: UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let spacing: CGFloat = 12
        let availableWidth = collectionView.bounds.width - spacing
        let cellWidth = availableWidth / 2
        return CGSize(width: cellWidth, height: 220)
    }
}

extension ViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfCharacters()
        
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: CharacterCell.identifier, for: indexPath) as? CharacterCell else {
            return UICollectionViewCell()
        }
        let character = viewModel.character(at: indexPath.item)
        cell.configure(with: character)
        return cell
    }
}

