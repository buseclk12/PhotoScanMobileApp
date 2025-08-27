//
//  GroupDetailView.swift
//  PhotoScanApp
//
//  Created by buse çelik on 25.08.2025.
//

import SwiftUI
import Photos

struct GroupDetailView: View {
    let groupResult: GroupResult
    @State private var selectedPhoto: PhotoItem?
    @Environment(\.presentationMode) var presentationMode
    
    private let columns = [
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20),
        GridItem(.flexible(), spacing: 20)
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 16) {
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .semibold))
                            Text("Back")
                                .font(.system(size: 16, weight: .medium))
                        }
                        .foregroundColor(Color(red: 59/255, green: 130/255, blue: 246/255))
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    
                    Spacer()
                }
                
                VStack(spacing: 8) {
                    Text(groupTitle)
                        .font(.system(size: 32, weight: .heavy))
                        .foregroundColor(Color(red: 59/255, green: 130/255, blue: 246/255))
                        .multilineTextAlignment(.center)
                    
                    Text("\(groupResult.count) photos")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color(red: 100/255, green: 116/255, blue: 139/255))
                }
                .padding(.horizontal, 20)
            }
            .padding(.top, 20)
            .padding(.bottom, 16)
                    .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 248/255, green: 250/255, blue: 252/255),
                    Color(red: 241/255, green: 245/255, blue: 249/255),
                    Color(red: 226/255, green: 232/255, blue: 240/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
            
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(groupResult.photos) { photo in
                        PhotoThumbnailView(photo: photo)
                            .frame(maxWidth: .infinity)
                            .onTapGesture {
                                selectedPhoto = photo
                            }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
            }
        }
        .background(
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 248/255, green: 250/255, blue: 252/255),
                    Color(red: 241/255, green: 245/255, blue: 249/255),
                    Color(red: 226/255, green: 232/255, blue: 240/255)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .navigationBarHidden(true)
        .sheet(item: $selectedPhoto) { photo in
            ImageDetailView(photo: photo, allPhotos: groupResult.photos)
        }
    }
    
    private var groupTitle: String {
        if let group = groupResult.group {
            return "Group \(group.rawValue.uppercased())"
        } else {
            return "Others"
        }
    }
}

struct PhotoThumbnailView: View {
    let photo: PhotoItem
    @State private var image: UIImage?
    
    var body: some View {
        Group {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            } else {
                Rectangle()
                    .fill(Color(red: 226/255, green: 232/255, blue: 240/255))
                    .overlay(
                        VStack(spacing: 6) {
                            Image(systemName: "photo.fill")
                                .font(.system(size: 28))
                                .foregroundColor(Color(red: 59/255, green: 130/255, blue: 246/255).opacity(0.7))
                            Image(systemName: "arrow.clockwise")
                                .font(.system(size: 20))
                                .foregroundColor(Color(red: 59/255, green: 130/255, blue: 246/255))
                        }
                    )
            }
        }
        .frame(height: 160)
        .clipped()
        .cornerRadius(20)
        .shadow(color: Color(red: 59/255, green: 130/255, blue: 246/255).opacity(0.15), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.3), lineWidth: 1.5)
        )
        .onAppear {
            loadThumbnail()
        }
    }
    
    private func loadThumbnail() {
        let asset = PHAsset.fetchAssets(withLocalIdentifiers: [photo.localIdentifier], options: nil).firstObject
        
        guard let asset = asset else {
            print("Asset not found for identifier: \(photo.localIdentifier)")
            return
        }
        
        let options = PHImageRequestOptions()
        options.deliveryMode = .opportunistic
        options.isNetworkAccessAllowed = true
        options.resizeMode = .fast
        
        let targetSize = CGSize(width: 300, height: 300)
        
        PHImageManager.default().requestImage(
            for: asset,
            targetSize: targetSize,
            contentMode: .aspectFill,
            options: options
        ) { result, info in
            DispatchQueue.main.async {
                if let result = result {
                    print("Successfully loaded image for: \(photo.localIdentifier)")
                    self.image = result
                } else {
                    print("Failed to load image for asset: \(photo.localIdentifier)")
                    if let error = info?[PHImageErrorKey] as? Error {
                        print("Error: \(error)")
                    }
                }
            }
        }
    }
}

