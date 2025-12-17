//
//  Thumbnail.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 15/12/25.
//

import Foundation

struct Thumbnail: Decodable {
    let domain: String
    let basePath: String
    let key: String
    
    var imageUrl: URL? {
        URL(string: "\(domain)/\(basePath)/0/\(key)")
    }
}

