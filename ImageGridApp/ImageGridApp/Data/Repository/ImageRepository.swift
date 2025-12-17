//
//  ImageRepository.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import Foundation
import UIKit

protocol ImageRepository {
    /// Fetches the list of image metadata items
    func fetchImageList(completion: @escaping ([ImageItem]) -> Void)
    /// Loads an image for the given URL
    func loadImage(url: URL, key: String, completion: @escaping (UIImage?) -> Void) -> URLSessionDataTask?
}
