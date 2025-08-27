# 📸 PhotoScan - Smart Photo Organization

A modern iOS app that intelligently groups and organizes your photo library using advanced similarity detection.

## ✨ Features

- **Smart Grouping**: Automatically groups similar photos together
- **Modern UI**: Clean, minimalist design with smooth animations
- **Real-time Progress**: Live scanning progress with percentage updates
- **Interactive Cards**: Horizontal scrolling through photo groups
- **Detail View**: Full-screen photo browsing with swipe navigation
- **Onboarding**: First-time user experience with app introduction

## 🎨 Design Highlights

- **Glassmorphism Cards**: Beautiful frosted glass effect on group cards
- **Gradient Backgrounds**: Modern blue-gray color palette
- **Smooth Animations**: Spring-based animations for delightful interactions
- **Responsive Layout**: Adapts to different screen sizes
- **Dark Mode Ready**: Built with system color support

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/photoscan.git
   cd photoscan
   ```

2. **Open in Xcode**
   ```bash
   open PhotoScanApp.xcodeproj
   ```

3. **Build and Run**
   - Select your target device or simulator
   - Press `Cmd + R` to build and run

## 📱 How It Works

1. **Start Scan**: Tap the "Start Scan" button to begin analyzing your photo library
2. **Watch Progress**: See real-time progress as photos are processed
3. **Browse Groups**: Scroll through automatically created photo groups
4. **Explore Photos**: Tap any group to view photos in detail
5. **Swipe Navigation**: Use swipe gestures to navigate between photos

## 🏗️ Architecture

Built with modern iOS development practices:

- **UIKit + SwiftUI**: Hybrid approach for optimal performance
- **SOLID Principles**: Clean, modular code architecture
- **Combine Framework**: Reactive programming for data flow
- **MVVM Pattern**: Separation of concerns with ViewModels
- **Modular Views**: Reusable UI components

## 📂 Project Structure

```
PhotoScanApp/
├── Views/
│   ├── PhotoGroupsView.swift     # Main photo groups display
│   ├── ProgressView.swift        # Scanning progress indicator
│   ├── ActionButtonsView.swift   # Scan/Reset buttons
│   └── GroupCell.swift          # Individual group cards
├── ViewController.swift          # Main coordinator
├── PhotoScanViewModel.swift      # Business logic
├── GroupDetailView.swift         # Photo detail view
├── ImageDetailView.swift         # Full-screen photo view
└── OnboardingViewController.swift # First-time user experience
```

## 🎯 Key Components

### PhotoGroupsView
- Horizontal scrolling collection view
- Page control indicator
- Animated title and subtitle
- Glassmorphism card design

### ProgressView
- Real-time progress bar
- Percentage and count display
- Auto-hide on completion
- Smooth animations

### ActionButtonsView
- Gradient scan button
- Reset functionality
- Button press animations
- State management

## 🔧 Requirements

- iOS 14.0+
- Xcode 12.0+
- Swift 5.3+
- Photos framework permission

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📞 Support

If you have any questions or need help, feel free to:
- Open an issue on GitHub
- Contact the development team
- Check the documentation

---

**Made with ❤️ for iOS developers**
