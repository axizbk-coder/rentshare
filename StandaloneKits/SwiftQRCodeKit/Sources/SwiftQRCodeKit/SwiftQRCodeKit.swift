import Foundation

public enum QRPayloadError: Error, Equatable, Sendable {
    case emptyText
    case unsupportedURL
}

public enum QRErrorCorrection: String, CaseIterable, Sendable {
    case low = "L", medium = "M", quartile = "Q", high = "H"
}

/// UTF-8 QR payloads; web links are restricted to HTTP(S) with a host and no credentials.
public struct QRPayload: Equatable, Sendable {
    public let text: String
    public var data: Data { Data(text.utf8) }

    public init(text: String) throws {
        guard !text.isEmpty else { throw QRPayloadError.emptyText }
        self.text = text
    }

    public init(webURL: URL) throws {
        guard let components = URLComponents(url: webURL, resolvingAgainstBaseURL: false),
              let scheme = components.scheme?.lowercased(), ["https","http"].contains(scheme),
              let host = components.host, !host.isEmpty,
              components.user == nil, components.password == nil else {
            throw QRPayloadError.unsupportedURL
        }
        try self.init(text: webURL.absoluteString)
    }
}

#if canImport(CoreImage) && canImport(CoreGraphics)
import CoreImage
import CoreGraphics

public enum QRRenderer {
    /// Returns an integer-scaled, noninterpolated CIImage; nil for unsupported payloads/scales.
    public static func image(for payload: QRPayload, level: QRErrorCorrection = .medium,
                             scale: Int = 8) -> CIImage? {
        guard (1...32).contains(scale),
              let filter = CIFilter(name: "CIQRCodeGenerator") else { return nil }
        filter.setValue(payload.data, forKey: "inputMessage")
        filter.setValue(level.rawValue, forKey: "inputCorrectionLevel")
        guard let output = filter.outputImage else { return nil }
        return output.transformed(by: CGAffineTransform(scaleX: CGFloat(scale), y: CGFloat(scale)))
    }
}
#endif
