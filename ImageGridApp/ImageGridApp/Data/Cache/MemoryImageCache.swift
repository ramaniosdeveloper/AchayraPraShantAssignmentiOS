//
//  MemoryImageCache.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import UIKit

/// In-memory image cache using NSCache
final class MemoryImageCache {

    // Shared singleton instance
    static let shared = MemoryImageCache()

    // Underlying NSCache for automatic memory management
    private let cache = NSCache<NSString, UIImage>()

    // Retrieve image from memory cache
    func get(_ key: String) -> UIImage? {
        cache.object(forKey: key as NSString)
    }

    // Store image in memory cache
    func set(_ image: UIImage, key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
}
