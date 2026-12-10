import CoreMotion
import SwiftUI

/// Reads the device's physical orientation with CoreMotion so the card's
/// watermarks can change colour as the phone is tilted.
///
/// Values are smoothed (low-pass filtered) and normalised into a -1...1 range
/// so a full ±60° tilt maps to the full colour swing. When no motion data is
/// available (e.g. the simulator) the values rest at 0 and the watermarks
/// simply hold their base colours.
final class TiltModel: ObservableObject {
    /// Left / right tilt, roughly -1...1.
    @Published private(set) var roll: Double = 0
    /// Up / down tilt, roughly -1...1.
    @Published private(set) var pitch: Double = 0
    /// Becomes true once real motion data has arrived.
    @Published private(set) var isLive = false

    private let motion = CMMotionManager()
    private var started = false

    func start() {
        guard !started else { return }
        started = true
        guard motion.isDeviceMotionAvailable else { return }
        motion.deviceMotionUpdateInterval = 1.0 / 60.0
        // xArbitraryZVertical keeps the z-axis aligned with gravity, so the
        // reported roll/pitch are relative to "up" no matter how the phone is
        // held. That is exactly what we want for a tilt-driven effect.
        motion.startDeviceMotionUpdates(using: .xArbitraryZVertical, to: .main) { [weak self] data, _ in
            guard let self, let data else { return }
            let targetRoll = Self.normalize(data.attitude.roll)
            let targetPitch = Self.normalize(data.attitude.pitch)
            // Ease toward the target for a smooth, holographic feel.
            self.roll = self.roll * 0.8 + targetRoll * 0.2
            self.pitch = self.pitch * 0.8 + targetPitch * 0.2
            self.isLive = true
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }

    /// Map an attitude angle (radians) into a smooth, clamped -1...1 range.
    private static func normalize(_ angle: Double) -> Double {
        let maxAngle = Double.pi / 3.0 // treat ±60° as a full tilt
        return min(1, max(-1, angle / maxAngle))
    }
}
