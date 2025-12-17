//
//  APIServiceProtocol.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import UIKit

/// A protocol-safe version of network service for mocking and testing
protocol APIServiceProtocol {
    func fetchImageList(completion: @escaping (Result<[ImageItem], APIError>) -> Void)
    func downloadImage(
        url: URL,
        completion: @escaping (Result<UIImage, APIError>) -> Void
    ) -> URLSessionDataTask
}
