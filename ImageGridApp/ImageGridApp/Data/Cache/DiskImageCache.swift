//
//  DiskImageCache.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import UIKit

/// Disk-based image cache stored in the Caches directory
final class DiskImageCache {

    // Shared singleton instance
    static let shared = DiskImageCache()

    // Folder URL where cached images are stored
    private let folderURL: URL

    init() {
        // Base caches directory
        let base = FileManager.default.urls(
            for: .cachesDirectory,
            in: .userDomainMask
        ).first!

        // Disk cache folder path
        folderURL = base.appendingPathComponent("DiskImageCache")

        // Create cache directory if it does not exist
        if !FileManager.default.fileExists(atPath: folderURL.path) {
            try? FileManager.default.createDirectory(
                at: folderURL,
                withIntermediateDirectories: true
            )
        }
    }

    // Generate file URL for a given cache key
    private func fileURL(_ key: String) -> URL {
        folderURL.appendingPathComponent(key)
    }

    // Retrieve image from disk cache
    func get(_ key: String) -> UIImage? {
        let url = fileURL(key)
        guard let data = try? Data(contentsOf: url) else { return nil }
        return UIImage(data: data)
    }

    // Store image in disk cache
    func set(_ image: UIImage, key: String) {
        let url = fileURL(key)
        if let data = image.pngData() {
            try? data.write(to: url)
        }
    }
}

