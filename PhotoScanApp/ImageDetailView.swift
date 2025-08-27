//
//  ImageDetailView.swift
//  PhotoScanApp
//
//  Created by buse çelik on 25.08.2025.
//

import SwiftUI
import Photos

struct ImageDetailView: View {
    let photo: PhotoItem
    let allPhotos: [PhotoItem]
    
    @State private var currentIndex: Int
    @State private var image: UIImage?
    @Environment(\.dismiss) private var dismiss
    
    init(photo: PhotoItem, allPhotos: [PhotoItem]) {
        self.photo = photo
        self.allPhotos = allPhotos
        self._currentIndex = State(initialValue: allPhotos.firstIndex(of: photo) ?? 0)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color.black, Color.gray.opacity(0.8)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                if let image = image {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    VStack {
                        Image(systemName: "arrow.clockwise")
                            .font(.system(size: 30))
                            .foregroundColor(.white)
                    }
                }
            }
            .gesture(
                DragGesture()
                    .onEnded { value in
                        let threshold: CGFloat = 50
                        if value.translation.width > threshold && currentIndex > 0 {
                            currentIndex -= 1
                            loadCurrentImage()
                        } else if value.translation.width < -threshold && currentIndex < allPhotos.count - 1 {
                            currentIndex += 1
                            loadCurrentImage()
                        }
                    }
            )
            .navigationTitle("\(currentIndex + 1) of \(allPhotos.count)")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Close") {
                        dismiss()
                    }
                    .foregroundColor(.white)
                    .font(.system(size: 16, weight: .medium))
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Button(action: previousImage) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(currentIndex > 0 ? .white : .gray)
                        }
                        .disabled(currentIndex <= 0)
                        
                        Button(action: nextImage) {
                            Image(systemName: "chevron.right")
                                .foregroundColor(currentIndex < allPhotos.count - 1 ? .white : .gray)
                        }
                        .disabled(currentIndex >= allPhotos.count - 1)
                    }
                }
            }
        }
        .onAppear {
            loadCurrentImage()
        }
    }
    
    private func loadCurrentImage() {
        let currentPhoto = allPhotos[currentIndex]
        let asset = PHAsset.fetchAssets(withLocalIdentifiers: [currentPhoto.localIdentifier], options: nil).firstObject
        
        guard let asset = asset else { return }
        
        let options = PHImageRequestOptions()
        options.deliveryMode = .highQualityFormat
        options.isNetworkAccessAllowed = true
        options.isSynchronous = false
        options.resizeMode = .exact
        
        PHImageManager.default().requestImage(
            for: asset,
            targetSize: PHImageManagerMaximumSize,
            contentMode: .aspectFit,
            options: options
        ) { result, info in
            DispatchQueue.main.async {
                if let result = result {
                    self.image = result
                } else {
                    print("Failed to load full image for: \(currentPhoto.localIdentifier)")
                }
            }
        }
    }
    
    private func previousImage() {
        if currentIndex > 0 {
            currentIndex -= 1
            loadCurrentImage()
        }
    }
    
    private func nextImage() {
        if currentIndex < allPhotos.count - 1 {
            currentIndex += 1
            loadCurrentImage()
        }
    }
}

