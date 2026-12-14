//
//  CharactersCell.swift
//  StarWarsExplorer
//
//  Created by Виктор on 10.12.2026.
//

import SnapKit
import UIKit

class CharacterCell: UICollectionViewCell {
    static let identifier = "CharacterCell"
    
    private let characterImageView = UIImageView()
    private let nameLabel = UILabel()
    private let heightLabel = UILabel()
    private let massLabel = UILabel()
    
    private var imageTask: Task<Void, Never>?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupUI() {
        contentView.backgroundColor = .secondarySystemBackground
        contentView.layer.cornerRadius = 12
        contentView.clipsToBounds = true
        
        characterImageView.image = UIImage(systemName: "person.fill")
        characterImageView.contentMode = .scaleAspectFit
        characterImageView.tintColor = .systemGray
        characterImageView.backgroundColor = .systemGray5
        
        nameLabel.font = .systemFont(ofSize: 16, weight: .bold)
        nameLabel.numberOfLines = 2
        
        heightLabel.font = .systemFont(ofSize: 13)
        heightLabel.textColor = .secondaryLabel
        
        massLabel.font = .systemFont(ofSize: 13)
        massLabel.textColor = .secondaryLabel
        
        contentView.addSubview(characterImageView)
        contentView.addSubview(nameLabel)
        contentView.addSubview(heightLabel)
        contentView.addSubview(massLabel)
        
    }
    
    func setupConstraints() {
        characterImageView.snp.makeConstraints {
            $0.top.leading.trailing.equalToSuperview().inset(12)
            $0.height.equalTo(100)
        }
        nameLabel.snp.makeConstraints{
            $0.top.equalTo(characterImageView.snp.bottom).offset(8)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        heightLabel.snp.makeConstraints {
            $0.top.equalTo(nameLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        massLabel.snp.makeConstraints {
            $0.top.equalTo(heightLabel.snp.bottom).offset(4)
            $0.leading.trailing.equalToSuperview().inset(12)
        }
        
    }
    func configure(with character: StarWarsCharacter) {
        imageTask?.cancel()
        imageTask = nil
        
        nameLabel.text = character.name
        heightLabel.text = "Рост: \(character.height) см"
        massLabel.text = "Вес: \(character.mass) кг"
        
        characterImageView.image = UIImage(systemName: "person.fill")
        guard let imageURL = character.imageURL else {
            
            return
        }
        loadCharacterImage(from: imageURL)
    }
    private func loadCharacterImage(from url: URL) {

        imageTask = Task { [weak self] in

            do {
                let image = try await ImageLoader.shared.loadImage(from: url)

                guard !Task.isCancelled else {
                    return
                }

                self?.characterImageView.image = image

            } catch {
                guard !Task.isCancelled else {
                    return
                }

                print("Ошибка загрузки изображения: \(error)")
            }
        }
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        imageTask?.cancel()
        imageTask = nil
        characterImageView.image = UIImage(systemName: "person.fill")
    }
}
