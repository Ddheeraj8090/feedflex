# FeedFlex - Flutter Image Feed Application

A Flutter application that allows users to select, upload, and display images in two different feed layouts.

## Features

✅ **Multiple Image Selection** - Select multiple images from gallery at once

✅ **One-by-One Upload** - Images are uploaded and processed one at a time with progress indicator

✅ **Base64 Storage** - All images are stored locally in Base64 format

✅ **Two Feed Layouts:**
- **Fixed Card Layout** - Each card occupies 70% of screen height with original quality maintained
- **Dynamic Card Layout** - Card height adjusts automatically based on image aspect ratio (Instagram/Twitter style)

✅ **Image Quality** - No stretching or distortion, proper handling of portrait, landscape, and square images

✅ **Delete Functionality** - Remove images from feed with a single tap

✅ **Modern UI/UX** - Clean, intuitive interface with smooth animations

## Technical Implementation

### Architecture
- **State Management**: Provider pattern
- **Image Storage**: Base64 encoding
- **Image Picker**: image_picker package
- **Responsive Design**: MediaQuery for adaptive layouts

### Project Structure
```
lib/
├── main.dart                    # App entry point
├── models/
│   └── image_mode.dart         # ImageModel data class
├── providers/
│   └── image_provider.dart     # State management
├── screens/
│   └── home_screen.dart        # Main screen
└── widgets/
    ├── fixed_card.dart         # Fixed layout card
    └── dynamic_card.dart       # Dynamic layout card
```

## Getting Started

### Prerequisites
- Flutter SDK (3.11.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or Physical Device

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/Ddheeraj8090/feedflex
cd FeedFlex
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Run the application**
```bash
flutter run
```

### For Android
Make sure you have the following permissions in `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
```

### For iOS
Add the following to `ios/Runner/Info.plist`:
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to select images</string>
```

## How to Use

1. **Launch the app** - You'll see an empty state with instructions

2. **Add Images** - Tap the "Add Images" button to select multiple images from your gallery

3. **Upload Progress** - Watch as images are uploaded one by one with a progress indicator

4. **Switch Layouts** - Use the toggle buttons in the app bar to switch between:
   - Fixed Layout (📱 icon) - 70% screen height cards
   - Dynamic Layout (📊 icon) - Aspect ratio based cards

5. **Delete Images** - Tap the X button on any card to remove it from the feed

## Key Features Explained

### Fixed Card Layout
- Each card takes exactly 70% of the screen height
- Images maintain their original aspect ratio
- Uses `BoxFit.contain` to prevent distortion
- Perfect for consistent scrolling experience

### Dynamic Card Layout
- Card height automatically adjusts based on image dimensions
- Maintains original aspect ratio
- Uses `BoxFit.cover` for full card coverage
- Similar to Instagram/Twitter feed experience

### Upload Process
- Images are selected using `image_picker` package
- Each image is processed sequentially (one by one)
- Progress indicator shows current upload status
- Images are converted to Base64 and stored in memory
- Aspect ratio is calculated and stored with each image

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  image_picker: ^1.0.7      # For selecting images
  provider: ^6.1.2          # State management
  path_provider: ^2.1.2     # File path utilities
```

## Performance Considerations

- Base64 encoding is used for simplicity in this assignment
- For production apps, consider using file paths or cloud storage
- Large images are handled efficiently with Flutter's image caching
- Memory management is handled by Flutter's widget lifecycle

## Testing

Test the app with:
- ✅ Portrait images (9:16, 3:4)
- ✅ Landscape images (16:9, 4:3)
- ✅ Square images (1:1)
- ✅ Multiple images at once
- ✅ Very large images
- ✅ Switching between layouts

## Future Enhancements

- Persistent storage using SQLite or Hive
- Image editing capabilities
- Share functionality
- Cloud backup
- Image compression options

## Assignment Completion Checklist

- ✅ Multiple image selection from gallery
- ✅ One-by-one upload with progress indicator
- ✅ Base64 local storage
- ✅ Fixed Card Layout (70% screen height)
- ✅ Dynamic Card Layout (aspect ratio based)
- ✅ No image distortion or stretching
- ✅ Proper handling of all orientations
- ✅ Clean, modern UI/UX
- ✅ Delete functionality
- ✅ Smooth animations and transitions

## Contact

For any questions or issues, please contact the developer.

---

**Built with ❤️ using Flutter**
