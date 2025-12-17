//
//  ImageItem.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import Foundation

struct ImageItem: Decodable, Identifiable {
    let id: String
    let thumbnail: Thumbnail
}
