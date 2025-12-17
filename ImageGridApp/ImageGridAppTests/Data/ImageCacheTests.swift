//
//  ImageCacheTests.swift
//  ImageGridAppTests
//
//  Created by Raman Kumar on 17/12/25.
//

import XCTest
@testable import ImageGridApp

final class MemoryImageCacheTests: XCTestCase {

    func testSetAndGetImage() {
        let cache = MemoryImageCache.shared
        let image = UIImage(systemName: "star")!
        let key = "test-key"

        cache.set(image, key: key)
        let cached = cache.get(key)

        XCTAssertNotNil(cached)
    }
}
