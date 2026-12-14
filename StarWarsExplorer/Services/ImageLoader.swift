//
//  ImageLoader.swift
//  StarWarsExplorer
//
//  Created by Виктор on 14.12.2026.
//
import UIKit




class ImageLoader {
    
    
    static let shared = ImageLoader()
    
    private let cache = NSCache<NSURL, UIImage> ()
    
    private init() {}

    func loadImage(from url: URL) async throws -> UIImage {
        let cacheKey = url as NSURL

        if let cachedImage = cache.object(forKey: cacheKey) {
            return cachedImage
        }
        

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        guard httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        guard let image = UIImage(data: data) else {
            throw URLError(.cannotDecodeContentData)
        }
        cache.setObject(image, forKey: cacheKey)
        return image
    }
}
