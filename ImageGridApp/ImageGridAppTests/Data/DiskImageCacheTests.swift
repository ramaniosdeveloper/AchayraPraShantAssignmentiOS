//
//  DiskImageCacheTests.swift
//  ImageGridApp
//
//  Created by Raman Kumar on 17/12/25.
//



import XCTest
@testable import ImageGridApp

final class DiskImageCacheTests: XCTestCase {

    func testSaveAndLoadImageFromDisk() {
        let cache = DiskImageCache.shared
        let image = UIImage(systemName: "heart")!
        let key = "disk-test-key"

        cache.set(image, key: key)
        let cached = cache.get(key)

        XCTAssertNotNil(cached)
    }
}
