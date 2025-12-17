//
//  LoadImageUseCase.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import Foundation
import UIKit

/// Use case responsible for loading an image
/// Delegates caching and network logic to the repository
final class LoadImageUseCase {

    /// Repository that handles image loading and caching
    private let repository: ImageRepository

    init(repository: ImageRepository) {
        self.repository = repository
    }

    /// Executes image loading for the given URL
    /// - Parameters:
    ///   - url: Image URL
    ///   - key: String
    ///   - completion: Returns image
    /// - Returns: `URLSessionDataTask
    func execute(
        url: URL,
        key: String,
        completion: @escaping (UIImage?) -> Void
    ) -> URLSessionDataTask? {
        repository.loadImage(
            url: url,
            key: key,
            completion: completion
        )
    }
}

