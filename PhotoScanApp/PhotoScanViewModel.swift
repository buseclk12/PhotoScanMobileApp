//
//  PhotoScanViewModel.swift
//  PhotoScanApp
//
//  Created by buse çelik on 25.08.2025.
//

import Foundation
import Photos
import Combine

@MainActor
class PhotoScanViewModel: ObservableObject {
    @Published var scanProgress: ScanProgress?
    @Published var groupResults: [GroupResult] = []
    @Published var isScanning = false
    @Published var hasPermission = false
    
    private var cancellables = Set<AnyCancellable>()
    private let progressKey = "scanProgress"
    private let resultsKey = "groupResults"
    
    private var allGroupResults: [GroupResult] = []
    private var currentSearchText: String = ""
    
    init() {
        loadPersistedData()
        checkPhotoPermission()
    }
    
    func searchGroups(with searchText: String) {
        currentSearchText = searchText.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        
        if currentSearchText.isEmpty {
            groupResults = allGroupResults
        } else {
            groupResults = allGroupResults.filter { groupResult in
                if let group = groupResult.group {
                    return group.rawValue.lowercased().contains(currentSearchText)
                } else {
                    return "others".contains(currentSearchText) || "other".contains(currentSearchText)
                }
            }
        }
    }
    
    func checkPhotoPermission() {
        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        hasPermission = status == .authorized || status == .limited
        
        if status == .notDetermined {
            PHPhotoLibrary.requestAuthorization(for: .readWrite) { [weak self] status in
                DispatchQueue.main.async {
                    self?.hasPermission = status == .authorized || status == .limited
                }
            }
        }
    }
    
    func startScan() {
        guard hasPermission else { return }
        
        isScanning = true
        Task {
            await performScan()
        }
    }
    
    private func performScan() async {
        let fetchOptions = PHFetchOptions()
        fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
        let assets = PHAsset.fetchAssets(with: .image, options: fetchOptions)
        
        let totalAssets = assets.count
        var processedAssets = 0
        var lastProcessedIndex = 0
        var photos: [PhotoItem] = []
        
        if let savedProgress = scanProgress, !savedProgress.isCompleted {
            processedAssets = savedProgress.processedAssets
            lastProcessedIndex = savedProgress.lastProcessedIndex
            photos = loadSavedPhotos()
        }
        
        for i in lastProcessedIndex..<totalAssets {
            let asset = assets.object(at: i)
            let hashValue = asset.reliableHash()
            let photoItem = PhotoItem(asset: asset, hashValue: hashValue)
            photos.append(photoItem)
            
            processedAssets += 1
            lastProcessedIndex = i + 1
            
            let progress = ScanProgress(
                totalAssets: totalAssets,
                processedAssets: processedAssets,
                lastProcessedIndex: lastProcessedIndex,
                isCompleted: false
            )
            
            scanProgress = progress
            updateGroupResults(from: photos)
            persistData()
            
            try? await Task.sleep(nanoseconds: 100_000) // 0.1ms
        }
        
        let finalProgress = ScanProgress(
            totalAssets: totalAssets,
            processedAssets: processedAssets,
            lastProcessedIndex: lastProcessedIndex,
            isCompleted: true
        )
        
        scanProgress = finalProgress
        isScanning = false
        persistData()
    }
    
    private func updateGroupResults(from photos: [PhotoItem]) {
        var groupDict: [PhotoGroup?: [PhotoItem]] = [:]
        
        for group in PhotoGroup.allCases {
            groupDict[group] = []
        }
        groupDict[nil] = [] 
        
        for photo in photos {
            groupDict[photo.group, default: []].append(photo)
        }
        
        allGroupResults = groupDict.compactMap { group, photos in
            guard !photos.isEmpty else { return nil }
            return GroupResult(group: group, photos: photos)
        }.sorted { result1, result2 in
            if result1.group == nil { return false }
            if result2.group == nil { return true }
            return result1.group!.rawValue < result2.group!.rawValue
        }
        
        searchGroups(with: currentSearchText)
    }
    
    private func persistData() {
        if let progress = scanProgress {
            UserDefaults.standard.set(try? JSONEncoder().encode(progress), forKey: progressKey)
        }
        
        UserDefaults.standard.set(try? JSONEncoder().encode(groupResults), forKey: resultsKey)
    }
    
    private func loadPersistedData() {
        if let progressData = UserDefaults.standard.data(forKey: progressKey),
           let progress = try? JSONDecoder().decode(ScanProgress.self, from: progressData) {
            scanProgress = progress
        }
        
        if let resultsData = UserDefaults.standard.data(forKey: resultsKey),
           let results = try? JSONDecoder().decode([GroupResult].self, from: resultsData) {
            allGroupResults = results
            groupResults = results
        }
    }
    
    private func loadSavedPhotos() -> [PhotoItem] {
        var allPhotos: [PhotoItem] = []
        for result in groupResults {
            allPhotos.append(contentsOf: result.photos)
        }
        return allPhotos
    }
    
    func resetScan() {
        scanProgress = nil
        groupResults = []
        allGroupResults = []
        currentSearchText = ""
        isScanning = false
        UserDefaults.standard.removeObject(forKey: progressKey)
        UserDefaults.standard.removeObject(forKey: resultsKey)
    }
}
