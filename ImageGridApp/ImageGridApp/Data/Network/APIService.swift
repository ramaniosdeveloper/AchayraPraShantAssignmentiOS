//
//  APIService.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import UIKit

/// Custom error types for networking and parsing failures
enum APIError: Error, LocalizedError {
    case invalidURL
    case requestFailed(Error)
    case invalidResponse
    case noData
    case decodingFailed(Error)
    case invalidImageData

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The request URL is invalid."
        case .requestFailed(let err):
            return "Network request failed: \(err.localizedDescription)"
        case .invalidResponse:
            return "Server returned an invalid response."
        case .noData:
            return "No data received from the server."
        case .decodingFailed(let err):
            return "Failed to decode JSON: \(err.localizedDescription)"
        case .invalidImageData:
            return "Failed to load image data."
        }
    }
}

/// API service implementation for network requests
final class APIService: APIServiceProtocol {

    static let shared = APIService()
    private init() {}

    private enum Constants {
        static let imageListURL =
            "https://acharyaprashant.org/api/v2/content/misc/media-coverages?limit=200"
    }

    // MARK: - Fetch Image List (Metadata)

    func fetchImageList(completion: @escaping (Result<[ImageItem], APIError>) -> Void) {
        guard let url = URL(string: Constants.imageListURL) else {
            completion(.failure(.invalidURL))
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                completion(.failure(.requestFailed(error)))
                return
            }

            guard let response = response as? HTTPURLResponse,
                  200..<300 ~= response.statusCode else {
                completion(.failure(.invalidResponse))
                return
            }

            guard let data = data else {
                completion(.failure(.noData))
                return
            }

            do {
                let decoded = try JSONDecoder().decode([ImageItem].self, from: data)
                completion(.success(decoded))
            } catch {
                completion(.failure(.decodingFailed(error)))
            }

        }.resume()
    }

    // MARK: - Download Image

    func downloadImage(
        url: URL,
        completion: @escaping (Result<UIImage, APIError>) -> Void
    ) -> URLSessionDataTask {

        let task = URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                completion(.failure(.requestFailed(error)))
                return
            }

            guard let data = data else {
                completion(.failure(.noData))
                return
            }

            guard let image = UIImage(data: data) else {
                completion(.failure(.invalidImageData))
                return
            }

            completion(.success(image))
        }

        task.resume()
        return task
    }
}
