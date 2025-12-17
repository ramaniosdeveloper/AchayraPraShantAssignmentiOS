//
//  ImageRepositoryImpl.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import Foundation
import UIKit

@MainActor
final class ImageRepositoryImpl: ImageRepository {

    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }

    // MARK: - Fetch Image List (Metadata)
    func fetchImageList(completion: @escaping ([ImageItem]) -> Void) {
        apiService.fetchImageList { result in
            switch result {

            case .success(let items):
                completion(items)

            case .failure(let error):
                print(" Failed to fetch metadata: \(error.localizedDescription)")
                completion([])   // gracefully return empty list OR you can add error callback
            }
        }
    }

    // MARK: - Load Image (Cache → Disk → Network)
    func loadImage(
        url: URL,
        key: String,
        completion: @escaping (UIImage?) -> Void
    ) -> URLSessionDataTask? {

        //  MEMORY CACHE
        if let cached = MemoryImageCache.shared.get(key) {
            completion(cached)
            return nil
        }

        //  DISK CACHE
        if let cached = DiskImageCache.shared.get(key) {
            MemoryImageCache.shared.set(cached, key: key)
            completion(cached)
            return nil
        }

        //  NETWORK LOAD
        return apiService.downloadImage(url: url) { result in
            switch result {

            case .success(let image):
                // Save to both caches
                MemoryImageCache.shared.set(image, key: key)
                DiskImageCache.shared.set(image, key: key)
                completion(image)

            case .failure(let error):
                print(" Image download failed: \(error.localizedDescription)")
                completion(nil)  // UI shows placeholder
            }
        }
    }
}
