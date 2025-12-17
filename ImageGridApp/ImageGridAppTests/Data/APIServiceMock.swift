//
//  APIServiceMock.swift
//  ImageGridAppTests
//
//  Created by Raman Kumar on 17/12/25.
//

import UIKit
import XCTest
@testable import ImageGridApp



final class MockAPIService: APIServiceProtocol {

    var fetchResult: Result<[ImageItem], APIError>?
    var downloadResult: Result<UIImage, APIError>?

    func fetchImageList(
        completion: @escaping (Result<[ImageItem], APIError>) -> Void
    ) {
        DispatchQueue.global().async {
            guard let result = self.fetchResult else { return }

            Task { @MainActor in
                completion(result)
            }
        }
    }

    func downloadImage(
        url: URL,
        completion: @escaping (Result<UIImage, APIError>) -> Void
    ) -> URLSessionDataTask {

        DispatchQueue.global().async {
            guard let result = self.downloadResult else { return }

            Task { @MainActor in
                completion(result)
            }
        }

        return URLSession.shared.dataTask(with: url)
    }
}

