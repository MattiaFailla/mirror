# Mirror

A simple and elegant iOS mirror app that transforms your device into a high-quality mirror using the front-facing camera.

## Features

- **Real-time mirror functionality** using the front-facing camera
- **Pinch-to-zoom** support (1x to 5x zoom)
- **Auto-brightness control** - automatically sets screen to maximum brightness for optimal visibility
- **Clean interface** with white borders for better lighting reflection
- **Full-screen experience** with hidden status bar
- **Optimized performance** with high-quality camera preview

## Screenshots

The app provides a clean, full-screen mirror experience with:
- White border strips on all sides for enhanced lighting
- Horizontally flipped camera view for natural mirror behavior
- Smooth zoom gestures for detailed viewing

## Requirements

- iOS device with front-facing camera
- iOS 14.0 or later
- Camera permissions

## Installation & Setup

This project uses [Tuist](https://tuist.io) for project generation and management.

### Prerequisites

1. **Install Tuist** (if not already installed):
   ```bash
   curl -Ls https://install.tuist.io | bash
   ```

2. **Verify Tuist installation**:
   ```bash
   tuist version
   ```

### Building the Project

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd Mirror
   ```

2. **Generate the Xcode project**:
   ```bash
   tuist generate
   ```

3. **Open the project**:
   ```bash
   open Mirror.xcworkspace
   ```
   
   Or simply:
   ```bash
   tuist generate --open
   ```

4. **Build and run**:
   - Select your target device or simulator
   - Press `Cmd + R` to build and run the app

### Alternative Launch Methods

You can also use Tuist's built-in commands:

```bash
# Generate and open the project
tuist generate --open

# Clean generated files
tuist clean

# Run tests
tuist test
```

## Usage

1. **Launch the app** - The camera permission dialog will appear on first launch
2. **Grant camera access** - Required for mirror functionality
3. **Use pinch gestures** to zoom in/out (1x to 5x zoom range)
4. **The screen brightness** will automatically maximize for better visibility
5. **Exit the app** to restore original brightness settings

## Technical Details

### Architecture

- **SwiftUI** for the user interface
- **AVFoundation** for camera capture and preview
- **UIKit integration** for camera controls and brightness management

### Key Components

- `MirrorApp.swift` - Main app entry point
- `ContentView.swift` - Main UI layout with zoom gestures and brightness control
- `CameraView.swift` - Camera preview implementation using UIViewRepresentable
- `BrightnessController.swift` - Screen brightness management

### Camera Configuration

- Uses front-facing wide-angle camera
- High-quality capture session preset
- Aspect-fill video gravity for full-screen coverage
- Hardware-accelerated zoom with device limits

## Privacy

The app requires camera access to function as a mirror. The camera feed is processed locally on your device and no data is transmitted or stored externally.

## Development

### Project Structure

```
Mirror/
├── Mirror/
│   ├── Sources/           # Swift source files
│   ├── Resources/         # App assets and resources
│   └── Tests/            # Unit tests
├── Project.swift         # Tuist project configuration
├── Tuist.swift          # Tuist settings
└── README.md            # This file
```

### Building for Development

1. Make sure you have Xcode installed
2. Follow the installation steps above
3. The project will open in Xcode where you can modify and test

### Testing

Run tests using:
```bash
tuist test
```

Or through Xcode with `Cmd + U`.

## License

[Add your license information here]

## Contributing

[Add contribution guidelines here]
