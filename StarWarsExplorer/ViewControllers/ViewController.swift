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
    
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    private let errorLabel = UILabel()
    private let retryButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        setupUI()
        setupConstraints()
        loadData()
    }
    
    func setupUI() {
        view.backgroundColor = .systemBackground
        navigationItem.title = "Star Wars Explorer"
        
        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.register(CharacterCell.self, forCellWithReuseIdentifier: CharacterCell.identifier)
        collectionView.dataSource = self
        
        activityIndicator.color = .systemGray
        activityIndicator.hidesWhenStopped = true
        view.addSubview(activityIndicator)
        
        errorLabel.font = .systemFont(ofSize: 16)
        errorLabel.textColor = .secondaryLabel
        errorLabel.textAlignment = .center
        errorLabel.numberOfLines = 0
        errorLabel.isHidden = true
        
        view.addSubview(errorLabel)
        
        retryButton.setTitle("Повторить", for: .normal)
        retryButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        retryButton.backgroundColor = .systemBlue
        retryButton.setTitleColor(.white, for: .normal)
        retryButton.layer.cornerRadius = 12
        retryButton.isHidden = true
        retryButton.addTarget(self, action: #selector(retryButtonTapped), for: .touchUpInside)
        
        view.addSubview(retryButton)
    }
    
    func setupConstraints() {
        collectionView.snp.makeConstraints {
            $0.top.equalTo(view.safeAreaLayoutGuide.snp.top)
            $0.leading.trailing.equalToSuperview().inset(16)
            $0.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
        activityIndicator.snp.makeConstraints {
            $0.center.equalToSuperview()
        }
        errorLabel.snp.makeConstraints {
            
            $0.centerY.equalToSuperview()
            $0.leading.trailing.equalToSuperview().inset(24)
            
        }
        retryButton.snp.makeConstraints {
            $0.top.equalTo(errorLabel.snp.bottom).offset(16)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(160)
            $0.height.equalTo(44)
            
        }
        
    }
    private func loadData() {
        
        updateUI(state: .loading)
        
        Task {
            do {
                
                try await viewModel.loadCharacters()
                
            } catch {
                
                print("Ошибка загрузки: \(error)")
            }
            
            updateUI(state: viewModel.state)
        }
    }
    @objc private func retryButtonTapped() {
        loadData()
    }
    private func updateUI(state: ViewState) {
        
        switch state {
            
        case .idle:
            activityIndicator.stopAnimating()
            errorLabel.isHidden = true
            retryButton.isHidden = true
            collectionView.isHidden = true
            
        case .loading:
            activityIndicator.startAnimating()
            errorLabel.isHidden = true
            retryButton.isHidden = true
            collectionView.isHidden = true
            
        case .success:
            activityIndicator.stopAnimating()
            errorLabel.isHidden = true
            retryButton.isHidden = true
            collectionView.isHidden = false
            
            collectionView.reloadData()
            
        case .failure(let message):
            activityIndicator.stopAnimating()
            errorLabel.text = message
            errorLabel.isHidden = false
            retryButton.isHidden = false
            collectionView.isHidden = true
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

