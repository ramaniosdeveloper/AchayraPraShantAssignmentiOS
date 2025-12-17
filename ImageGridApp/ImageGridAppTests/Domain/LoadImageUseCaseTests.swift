//
//  LoadImageUseCaseTests.swift
//  ImageGridAppTests
//
//  Created by Raman Kumar on 17/12/25.
//

import XCTest
@testable import ImageGridApp

@MainActor
final class LoadImageUseCaseTests: XCTestCase {

    func testExecuteLoadsImage() async {
        let mockAPI = MockAPIService()
        
        // Construct repository and use case fully on MainActor
        let useCase = await MainActor.run {
            let repository = ImageRepositoryImpl(apiService: mockAPI)
            return LoadImageUseCase(repository: repository)
        }

        let image = UIImage(systemName: "square")!
        mockAPI.downloadResult = .success(image)

        let url = URL(string: "https://example.com/img.png")!

        let expectation = XCTestExpectation(description: "Load image")

        // Execute on MainActor
        await MainActor.run {
            _ = useCase.execute(url: url, key: "test") { loadedImage in
                XCTAssertNotNil(loadedImage)
                expectation.fulfill()
            }
        }

        await fulfillment(of: [expectation], timeout: 1)
    }
}
