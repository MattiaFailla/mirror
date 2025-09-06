import SwiftUI

public struct ContentView: View {
    @StateObject private var brightnessController = BrightnessController()
    @State private var zoomFactor: CGFloat = 1.0
    @State private var lastZoomFactor: CGFloat = 1.0
    @State private var brightnessTimer: Timer?
    @State private var orientation = UIDeviceOrientation.portrait
    
    public init() {}

    public var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Pure white background for maximum light reflection
                Color.white
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Top white strip - increased height for better lighting
                    Rectangle()
                        .fill(Color.white)
                        .frame(height: 50)
                    
                    HStack(spacing: 0) {
                        // Left white strip - increased width for better lighting
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 50)
                        
                        // Camera view with enhanced border
                        ZStack {
                            // White border around camera for better light reflection
                            Rectangle()
                                .fill(Color.white)
                                .padding(-2)
                            
                            CameraView(zoomFactor: $zoomFactor, orientation: $orientation)
                                .clipShape(Rectangle())
                                .scaleEffect(x: -1, y: 1) // Mirror the camera horizontally
                                .overlay(
                                    // Subtle white overlay to enhance brightness perception
                                    Rectangle()
                                        .fill(Color.white.opacity(0.02))
                                        .allowsHitTesting(false)
                                )
                                .gesture(
                                    MagnificationGesture()
                                        .onChanged { value in
                                            let newZoom = lastZoomFactor * value
                                            zoomFactor = max(1.0, min(newZoom, 5.0))
                                        }
                                        .onEnded { value in
                                            lastZoomFactor = zoomFactor
                                        }
                                )
                        }
                        
                        // Right white strip - increased width for better lighting
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 50)
                    }
                    
                    // Bottom white strip - increased height for better lighting
                    Rectangle()
                        .fill(Color.white)
                        .frame(height: 50)
                }
                
                // Brightness percentage indicator
                VStack {
                    Spacer()
                    HStack {
                        // Brightness icon
                        Image(systemName: brightnessController.isMaxBrightness ? "sun.max.fill" : "sun.max")
                            .foregroundColor(brightnessController.isMaxBrightness ? .yellow : .orange)
                        
                        // Brightness bar
                        ZStack(alignment: .leading) {
                            // Background bar
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 100, height: 8)
                            
                            // Filled portion based on brightness percentage
                            RoundedRectangle(cornerRadius: 4)
                                .fill(brightnessController.isMaxBrightness ? Color.green : Color.orange)
                                .frame(width: CGFloat(brightnessController.brightnessPercentage), height: 8)
                                .animation(.easeInOut(duration: 0.3), value: brightnessController.brightnessPercentage)
                        }
                        
                        // Percentage text
                        Text("\(brightnessController.brightnessPercentage)%")
                            .font(.caption)
                            .foregroundColor(.primary)
                            .frame(width: 35, alignment: .trailing)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(20)
                    .onTapGesture {
                        if !brightnessController.isMaxBrightness {
                            brightnessController.setMaxBrightness()
                        }
                    }
                    .padding(.bottom, 20)
                }
            }
        }
        .onAppear {
            brightnessController.setMaxBrightness()
            // Set up a timer to periodically ensure maximum brightness
            brightnessTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { _ in
                brightnessController.ensureMaxBrightness()
            }
            // Enable device orientation notifications
            UIDevice.current.beginGeneratingDeviceOrientationNotifications()
            // Set initial orientation
            orientation = UIDevice.current.orientation
        }
        .onDisappear {
            brightnessController.restoreOriginalBrightness()
            brightnessTimer?.invalidate()
            brightnessTimer = nil
            // Disable device orientation notifications
            UIDevice.current.endGeneratingDeviceOrientationNotifications()
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
            // Ensure brightness is maximized when app comes to foreground
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                brightnessController.setMaxBrightness()
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)) { _ in
            // Update orientation when device rotates
            orientation = UIDevice.current.orientation
        }
        .statusBarHidden()
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
