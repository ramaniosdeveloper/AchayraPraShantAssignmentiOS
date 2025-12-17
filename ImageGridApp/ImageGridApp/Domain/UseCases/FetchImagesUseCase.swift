//
//  FetchImagesUseCase.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import Foundation

/// Use case responsible for fetching image metadata list
/// Acts as an abstraction between ViewModel and Repository
final class FetchImagesUseCase {

    /// Repository handling data source (API / cache)
    private let repository: ImageRepository

    init(repository: ImageRepository) {
        self.repository = repository
    }

    /// Executes the use case to fetch image items
    /// - Parameter completion: Returns the fetched image list
    func execute(completion: @escaping ([ImageItem]) -> Void) {
        repository.fetchImageList { items in
            completion(items)
        }
    }
}

