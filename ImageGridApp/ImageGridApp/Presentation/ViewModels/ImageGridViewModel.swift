//
//  ImageGridViewModel.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import SwiftUI
import Foundation
import Combine

@MainActor
final class ImageGridViewModel: ObservableObject {

    @Published var items: [ImageItem] = []

    private let fetchImagesUseCase: FetchImagesUseCase
    private let loadImageUseCase: LoadImageUseCase

    private var tasks: [String: URLSessionDataTask] = [:]

    init(fetchImagesUseCase: FetchImagesUseCase,
         loadImageUseCase: LoadImageUseCase) {
        self.fetchImagesUseCase = fetchImagesUseCase
        self.loadImageUseCase = loadImageUseCase
    }

    /// Fetches images list safely on MainActor
    func fetchImages() {
        fetchImagesUseCase.execute { [weak self] list in
            Task { @MainActor in
                self?.items = list
            }
        }
    }

    /// Loads image for a specific grid item
    func loadImage(
        for item: ImageItem,
        completion: @escaping (UIImage?) -> Void
    ) {
        guard let url = item.thumbnail.imageUrl else { return }

        // Cancel any previous task for this item
        tasks[item.id]?.cancel()

        let task = loadImageUseCase.execute(
            url: url,
            key: item.id
        ) { image in
            Task { @MainActor in
                completion(image)
            }
        }

        if let task = task {
            tasks[item.id] = task
        }
    }

    /// Cancels image loading when cell goes off-screen
    func cancelLoad(for item: ImageItem) {
        tasks[item.id]?.cancel()
        tasks[item.id] = nil
    }
}

