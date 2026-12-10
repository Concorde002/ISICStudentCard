import SwiftUI
import CoreImage.CIFilterBuiltins

enum QRGenerator {
    /// Renders a QR code for `text` as a SwiftUI image.
    static func image(for text: String, scale: CGFloat = 8) -> Image? {
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(text.utf8)
        filter.correctionLevel = "M"
        guard let output = filter.outputImage else { return nil }
        let scaled = output.transformed(by: CGAffineTransform(scaleX: scale, y: scale))
        guard let cg = CIContext().createCGImage(scaled, from: scaled.extent) else { return nil }
        return Image(decorative: cg, scale: 1)
    }
}
