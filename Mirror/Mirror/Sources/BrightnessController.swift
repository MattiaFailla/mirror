import UIKit
import SwiftUI

class BrightnessController: ObservableObject {
    private var originalBrightness: CGFloat = 0.0
    private var brightnessObserver: NSObjectProtocol?
    
    @Published var isMaxBrightness: Bool = false
    @Published var brightnessPercentage: Int = 0
    
    init() {
        originalBrightness = UIScreen.main.brightness
        setupBrightnessObserver()
        updateBrightnessState() // Set initial values
    }
    
    deinit {
        if let observer = brightnessObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }
    
    private func setupBrightnessObserver() {
        // Monitor brightness changes to detect if user manually adjusts it
        brightnessObserver = NotificationCenter.default.addObserver(
            forName: UIScreen.brightnessDidChangeNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.updateBrightnessState()
        }
    }
    
    private func updateBrightnessState() {
        let currentBrightness = UIScreen.main.brightness
        isMaxBrightness = currentBrightness >= 0.99 // Account for floating point precision
        brightnessPercentage = Int(round(currentBrightness * 100))
    }
    
    func setMaxBrightness() {
        // Ensure we're setting to absolute maximum
        UIScreen.main.brightness = 1.0
        updateBrightnessState()
        
        // Add a small delay and set again to ensure it takes effect
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            UIScreen.main.brightness = 1.0
        }
    }
    
    func restoreOriginalBrightness() {
        UIScreen.main.brightness = originalBrightness
        updateBrightnessState()
    }
    
    /// Force brightness to maximum if it's been changed
    func ensureMaxBrightness() {
        if UIScreen.main.brightness < 0.99 {
            setMaxBrightness()
        }
    }
}
