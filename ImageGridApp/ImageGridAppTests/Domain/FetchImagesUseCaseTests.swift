//
//  FetchImagesUseCaseTests.swift
//  ImageGridAppTests
//
//  Created by Raman Kumar on 17/12/25.
//

import XCTest
@testable import ImageGridApp

final class FetchImagesUseCaseTests: XCTestCase {

    func testExecuteReturnsItems() async {
        await MainActor.run {
            let mockAPI = MockAPIService()
            let repository = ImageRepositoryImpl(apiService: mockAPI)
            let useCase = FetchImagesUseCase(repository: repository)

            mockAPI.fetchResult = .success([])

            let expectation = XCTestExpectation(description: "Fetch images")

            useCase.execute { items in
                XCTAssertNotNil(items)
                expectation.fulfill()
            }

            // Use async fulfillment
            Task {
                await fulfillment(of: [expectation], timeout: 1)
            }
        }
    }
}



