//
//  ImageCellView.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import SwiftUI

/// ImageCellView struct
struct ImageCellView: View {
    // Stored as `@State` because it is view-local UI state
    @State var image: UIImage? = nil
    // Model representing image metadata
    let item: ImageItem
    // Shared ViewModel responsible for image loading & caching
    let viewModel: ImageGridViewModel
    
    var body: some View {
        ZStack {
            // Show loaded image when available
            if let uiImage = image {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .clipped()
            } else {
                // Placeholder while image is loading
                Rectangle().fill(Color.gray.opacity(0.2))
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .onAppear {
            viewModel.loadImage(for: item) { loaded in
                self.image = loaded
            }
        }
        .onDisappear {
            // Cancel image loading when cell scrolls off-screen
            viewModel.cancelLoad(for: item)
        }
    }
}
