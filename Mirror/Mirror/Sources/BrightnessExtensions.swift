import UIKit
import SwiftUI

// MARK: - Brightness Optimization Extensions

extension UIScreen {
    /// Returns true if the screen is at maximum brightness
    var isAtMaxBrightness: Bool {
        return brightness >= 0.99
    }
    
    /// Safely sets brightness to maximum with validation
    func setMaximumBrightness() {
        brightness = 1.0
        
        // Double-check and retry if needed (sometimes iOS needs a moment)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            if self.brightness < 0.99 {
                self.brightness = 1.0
            }
        }
    }
}

extension Color {
    /// Pure white color optimized for maximum brightness perception
    static let mirrorWhite = Color(red: 1.0, green: 1.0, blue: 1.0)
    
    /// Slightly warm white that can appear brighter in certain lighting conditions
    static let warmMirrorWhite = Color(red: 1.0, green: 0.98, blue: 0.95)
}

// MARK: - Brightness Optimization Tips
/*
 Since iOS doesn't allow exceeding the 1.0 brightness limit, here are the techniques
 used in this app to maximize perceived brightness:
 
 1. **Pure White Backgrounds**: Maximum white coverage around the mirror
 2. **Increased Border Sizes**: Larger white strips for better light reflection
 3. **Brightness Monitoring**: Continuous monitoring and re-setting of brightness
 4. **Foreground Detection**: Re-maximize brightness when app returns to foreground
 5. **Visual Feedback**: User notification when brightness isn't at maximum
 6. **Subtle Overlays**: Very light white overlay to enhance brightness perception
 
 These techniques replicate the perceived "super brightness" of apps like Wallet
 without actually exceeding iOS brightness limits.
 */
