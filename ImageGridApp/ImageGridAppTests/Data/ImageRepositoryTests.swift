//
//  ImageRepositoryTests.swift
//  ImageGridAppTests
//
//  Created by Raman Kumar on 17/12/25.
//

import XCTest
@testable import ImageGridApp

@MainActor
final class ImageRepositoryTests: XCTestCase {

    var repository: ImageRepositoryImpl!
    var mockAPI: MockAPIService!

    override func setUp() {
        mockAPI = MockAPIService()
        repository = ImageRepositoryImpl(apiService: mockAPI)
    }

    func testFetchImageListSuccess() {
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

        repository.fetchImageList { items in
            XCTAssertEqual(items.count, 1)
            XCTAssertEqual(items.first?.id, "1")
            expectation.fulfill()
        }

        waitForExpectations(timeout: 1)
    }

    func testLoadImageFromNetwork() {
        let image = UIImage(systemName: "circle")!
        mockAPI.downloadResult = .success(image)

        let url = URL(string: "https://example.com/image.png")!
        let expectation = expectation(description: "Load image")

        _ = repository.loadImage(url: url, key: "img-key") { loadedImage in
            XCTAssertNotNil(loadedImage)
            expectation.fulfill()
        }

        waitForExpectations(timeout: 1)
    }
}

