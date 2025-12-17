//
//  ImageGridViewModelTests.swift
//  ImageGridAppTests
//
//  Created by Raman Kumar on 17/12/25.
//

import XCTest
@testable import ImageGridApp

@MainActor
final class ImageGridViewModelTests: XCTestCase {

    var viewModel: ImageGridViewModel!
    var mockAPI: MockAPIService!

    override func setUp() {
        mockAPI = MockAPIService()
        let repository = ImageRepositoryImpl(apiService: mockAPI)

        viewModel = ImageGridViewModel(
            fetchImagesUseCase: FetchImagesUseCase(repository: repository),
            loadImageUseCase: LoadImageUseCase(repository: repository)
        )
    }

    func testFetchImagesUpdatesItems() {
        let item = ImageItem(
            id: "1",
            thumbnail: Thumbnail(
                domain: "https://example.com",
                basePath: "path",
                key: "img"
            )
        )

        mockAPI.fetchResult = .success([item])

        let expectation = expectation(description: "Fetch images")

        viewModel.fetchImages()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            XCTAssertEqual(self.viewModel.items.count, 1)
            expectation.fulfill()
        }

        waitForExpectations(timeout: 1)
    }
}


