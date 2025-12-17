//
//  ImageGridApp.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import SwiftUI

@main
struct ImageGridApp: App {
    var body: some Scene {
        WindowGroup {
            ImageGridView(
                viewModel: ImageGridViewModel(
                    fetchImagesUseCase: FetchImagesUseCase(
                        repository: ImageRepositoryImpl(
                            apiService: APIService.shared
                        )
                    ),
                    loadImageUseCase: LoadImageUseCase(
                        repository: ImageRepositoryImpl(apiService: APIService.shared)
                    )
                )
            )
        }
    }
}
