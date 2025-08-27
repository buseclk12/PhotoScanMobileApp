//
//  PhotoItem.swift
//  PhotoScanApp
//
//  Created by buse çelik on 25.08.2025.
//

import Foundation
import Photos

struct PhotoItem: Codable, Identifiable, Equatable {
    let id: String
    let localIdentifier: String
    let hashValue: Double
    let group: PhotoGroup?
    let creationDate: Date?
    
    init(asset: PHAsset, hashValue: Double) {
        self.id = asset.localIdentifier
        self.localIdentifier = asset.localIdentifier
        self.hashValue = hashValue
        self.group = PhotoGroup.group(for: hashValue)
        self.creationDate = asset.creationDate
    }
}

struct ScanProgress: Codable {
    let totalAssets: Int
    let processedAssets: Int
    let lastProcessedIndex: Int
    let isCompleted: Bool
    
    var percentage: Double {
        guard totalAssets > 0 else { return 0 }
        return Double(processedAssets) / Double(totalAssets)
    }
}

struct GroupResult: Codable {
    let group: PhotoGroup?
    let photos: [PhotoItem]
    
    var count: Int { photos.count }
    var isEmpty: Bool { photos.isEmpty }
}

