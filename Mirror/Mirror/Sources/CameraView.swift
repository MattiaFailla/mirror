import SwiftUI
import AVFoundation

struct CameraView: UIViewRepresentable {
    @Binding var zoomFactor: CGFloat
    @Binding var orientation: UIDeviceOrientation
    
    func makeUIView(context: Context) -> CameraUIView {
        let cameraView = CameraUIView()
        cameraView.setupCamera()
        return cameraView
    }
    
    func updateUIView(_ uiView: CameraUIView, context: Context) {
        uiView.setZoomFactor(zoomFactor)
        uiView.updateOrientation(orientation)
    }
}

class CameraUIView: UIView {
    private var captureSession: AVCaptureSession!
    private var previewLayer: AVCaptureVideoPreviewLayer!
    private var frontCamera: AVCaptureDevice?
    private var currentZoomFactor: CGFloat = 1.0
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .black
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupCamera() {
        captureSession = AVCaptureSession()
        captureSession.sessionPreset = .high
        
        // Get front camera
        if let frontCameraDevice = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front) {
            frontCamera = frontCameraDevice
            
            do {
                let input = try AVCaptureDeviceInput(device: frontCameraDevice)
                
                if captureSession.canAddInput(input) {
                    captureSession.addInput(input)
                }
                
                // Setup preview layer
                previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
                previewLayer.videoGravity = .resizeAspectFill
                layer.addSublayer(previewLayer)
                
                // Start session
                DispatchQueue.global(qos: .userInitiated).async {
                    self.captureSession.startRunning()
                }
                
            } catch {
                print("Error setting up camera: \(error)")
            }
        }
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        previewLayer?.frame = bounds
    }
    
    func setZoomFactor(_ factor: CGFloat) {
        guard let device = frontCamera else { return }
        
        do {
            try device.lockForConfiguration()
            
            let clampedFactor = max(1.0, min(factor, device.activeFormat.videoMaxZoomFactor))
            device.videoZoomFactor = clampedFactor
            currentZoomFactor = clampedFactor
            
            device.unlockForConfiguration()
        } catch {
            print("Error setting zoom: \(error)")
        }
    }
    
    func updateOrientation(_ deviceOrientation: UIDeviceOrientation) {
        guard let previewLayer = previewLayer else { return }
        
        let videoOrientation: AVCaptureVideoOrientation
        
        switch deviceOrientation {
        case .portrait:
            videoOrientation = .portrait
        case .portraitUpsideDown:
            videoOrientation = .portraitUpsideDown
        case .landscapeLeft:
            videoOrientation = .landscapeRight // Counterintuitive but correct for camera
        case .landscapeRight:
            videoOrientation = .landscapeLeft // Counterintuitive but correct for camera
        default:
            // For face up, face down, or unknown orientations, keep current orientation
            return
        }
        
        DispatchQueue.main.async {
            if previewLayer.connection?.isVideoOrientationSupported == true {
                previewLayer.connection?.videoOrientation = videoOrientation
            }
        }
    }
    
    deinit {
        captureSession?.stopRunning()
    }
}
