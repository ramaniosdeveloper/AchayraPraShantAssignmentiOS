//
//  ImageGridView.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import SwiftUI

/// UI constants scoped specifically to `ImageGridView`
private enum Constants {
    static let minimumItemWidth: CGFloat = 120
    static let gridSpacing: CGFloat = 8
    static let gridPadding: CGFloat = 8
}

/// `ImageGridView`
struct ImageGridView: View {
    
    /// ViewModel injected from outside (Dependency Injection)
    @ObservedObject var viewModel: ImageGridViewModel
    
    /// Grid layout configuration
    private let columns = [
        GridItem(.adaptive(minimum: Constants.minimumItemWidth), spacing: Constants.gridSpacing)
    ]
    
    /// Main view body
    var body: some View {
        ScrollView {
            /// LazyVGrid ensures views are created only when needed,
            LazyVGrid(columns: columns, spacing: Constants.gridSpacing) {
                ForEach(viewModel.items) { item in
                    ImageCellView(
                        item: item,
                        viewModel: viewModel
                    )
                }
            }
            .padding(Constants.gridPadding)
        }
        /// Trigger API call when the view appears on screen
        .onAppear {
            viewModel.fetchImages()
        }
    }
}

