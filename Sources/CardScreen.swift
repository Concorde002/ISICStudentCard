import SwiftUI

/// "Show Card" tab: dark VALID bar with live timestamp, the teal ISIC
/// card, and swipeable pages.
struct CardScreen: View {
    @State private var page = 0
    /// Motion source that drives the tilt-reactive watermarks.
    @StateObject private var tilt = TiltModel()

    var body: some View {
        VStack(spacing: 16) {
            // Dark "VALID" bar with live clock.
            TimelineView(.periodic(from: Date(), by: 1)) { context in
                HStack(spacing: 8) {
                    Circle()
                        .fill(IsicTheme.validGreen)
                        .frame(width: 8, height: 8)
                    Text("VALID")
                        .font(.system(size: 13, weight: .heavy))
                        .tracking(2)
                    Spacer()
                    Text(context.date, format: .dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits).second(.twoDigits))
                        .font(.system(size: 15, weight: .semibold, design: .monospaced))
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 11)
                .background(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(IsicTheme.darkBar)
                )
            }

            // Swipeable card pages.
            TabView(selection: $page) {
                CardFrontView(tilt: tilt)
                    .tag(0)
                CardBackView(tilt: tilt)
                    .tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: 380)

            // Custom page dots.
            HStack(spacing: 6) {
                ForEach(0..<2, id: \.self) { index in
                    Capsule()
                        .fill(index == page ? IsicTheme.teal : IsicTheme.separator)
                        .frame(width: index == page ? 18 : 7, height: 7)
                }
            }
            .animation(.easeInOut(duration: 0.2), value: page)

            Text("Swipe through pages")
                .font(.system(size: 12))
                .foregroundStyle(IsicTheme.textSecondary)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(IsicTheme.screen)
        .onAppear { tilt.start() }
        .onDisappear { tilt.stop() }
    }
}

// MARK: - Card front

struct CardFrontView: View {
    @ObservedObject var tilt: TiltModel

    private let cardNumber = "S 123 456 789 012 X"

    var body: some View {
        VStack(spacing: 14) {
            HStack {
                // ISIC logo in a white box.
                IsicLogo(size: 34)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .background(
                        RoundedRectangle(cornerRadius: 9, style: .continuous)
                            .fill(.white)
                    )
                Spacer()
                Text("STUDENT")
                    .font(.system(size: 11, weight: .bold))
                    .tracking(1.5)
                    .foregroundStyle(.white.opacity(0.9))
            }

            HStack(alignment: .center, spacing: 14) {
                // Circular photo.
                ZStack {
                    Circle()
                        .fill(.white.opacity(0.25))
                    Image("studentPhoto")
                        .resizable()
                        .scaledToFill()
                }
                .frame(width: 84, height: 84)
                .clipShape(Circle())
                .overlay(Circle().stroke(.white.opacity(0.7), lineWidth: 2))

                VStack(alignment: .leading, spacing: 4) {
                    Text("Stanisław Tomaszewski")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white)
                    Text("Warsaw School of Economics")
                        .font(.system(size: 13))
                        .foregroundStyle(.white.opacity(0.85))

                    Text(cardNumber)
                        .font(.system(size: 13, weight: .semibold, design: .monospaced))
                        .tracking(1.6)
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .fill(IsicTheme.tealDeep.opacity(0.65))
                        )
                }
            }

            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("VALIDITY")
                        .font(.system(size: 9, weight: .bold))
                        .tracking(0.8)
                        .foregroundStyle(.white.opacity(0.7))
                    Text("12/2027")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("BORN")
                        .font(.system(size: 9, weight: .bold))
                        .tracking(0.8)
                        .foregroundStyle(.white.opacity(0.7))
                    Text("01. 1. 2008")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(.white)
                }
                Spacer()
                // QR code in a white box.
                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(.white)
                    if let qr = QRGenerator.image(for: "ISIC:S123456789012X:STANISLAW TOMASZEWSKI:12/2027", scale: 4) {
                        qr
                            .interpolation(.none)
                            .frame(width: 52, height: 52)
                    }
                }
                .frame(width: 68, height: 68)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(LinearGradient(
                        colors: [IsicTheme.teal, IsicTheme.tealDark],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                WatermarkField(tilt: tilt)
            }
        )
        .padding(.horizontal, 2)
    }
}

// MARK: - Card back

struct CardBackView: View {
    @ObservedObject var tilt: TiltModel

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            IsicLogo(size: 34)
                .padding(.horizontal, 10)
                .padding(.vertical, 7)
                .background(
                    RoundedRectangle(cornerRadius: 9, style: .continuous)
                        .fill(.white)
                )

            Text("International Student Identity Card")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(.white)

            VStack(spacing: 8) {
                backRow("Cardholder", "Stanisław Tomaszewski")
                backRow("University", "Warsaw School of Economics")
                backRow("Country", "Poland")
                backRow("Card number", "S 123 456 789 012 X")
                backRow("Valid until", "12/2027")
                backRow("Born", "01. 1. 2008")
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(.white.opacity(0.14))
            )

            Text("This card entitles the holder to worldwide student discounts. Show the QR code at participating stores to redeem your offers.")
                .font(.system(size: 12))
                .foregroundStyle(.white.opacity(0.85))
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
        .padding(18)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(LinearGradient(
                        colors: [IsicTheme.tealDark, IsicTheme.tealDeep],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                WatermarkField(tilt: tilt, subtle: true)
            }
        )
        .padding(.horizontal, 2)
    }

    private func backRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .font(.system(size: 12))
                .foregroundStyle(.white.opacity(0.75))
            Spacer()
            Text(value)
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(.white)
        }
    }
}

// MARK: - Tilt-reactive watermark

/// A single soft circular "ISIC" medallion. Its colour drifts as the device is
/// tilted, giving the card its holographic, motion-reactive watermark.
struct ISICMedallion: View {
    @ObservedObject var tilt: TiltModel
    let baseHue: Double
    let size: CGFloat
    var rotation: Double = 0
    var mirrored: Bool = false
    var opacity: Double = 0.30

    /// Base hue rotated by the current tilt so colours visibly shift.
    private var hue: Double {
        let shift = tilt.roll * 0.22 + tilt.pitch * 0.10
        var h = (baseHue + shift).truncatingRemainder(dividingBy: 1.0)
        if h < 0 { h += 1.0 }
        return h
    }

    private var color: Color {
        Color(hue: hue, saturation: 0.55, brightness: 1.0)
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(color.opacity(opacity))
            Circle()
                .strokeBorder(color.opacity(opacity + 0.15), lineWidth: max(1, size * 0.028))
                .padding(size * 0.10)
            Text("ISIC")
                .font(.system(size: size * 0.30, weight: .heavy))
                .tracking(1.5)
                .foregroundStyle(color.opacity(opacity + 0.22))
                .scaleEffect(x: mirrored ? -1 : 1)
        }
        .frame(width: size, height: size)
        .rotationEffect(.degrees(rotation))
    }
}

/// The scattered field of medallions behind the card content. Each medallion
/// re-colours as the phone is tilted (driven by `TiltModel`).
struct WatermarkField: View {
    @ObservedObject var tilt: TiltModel
    var subtle: Bool = false

    private var opacity: Double { subtle ? 0.20 : 0.30 }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                medallion(0.55, 120, CGPoint(x: w * 0.24, y: h * 0.15))
                medallion(0.90, 128, CGPoint(x: w * 0.82, y: h * 0.19), rotation: 16, mirrored: true)
                medallion(0.47, 84,  CGPoint(x: w * 0.03, y: h * 0.42))
                medallion(0.93, 150, CGPoint(x: w * 0.99, y: h * 0.48), rotation: -12)
                medallion(0.50, 112, CGPoint(x: w * 0.20, y: h * 0.70), rotation: 8)
                medallion(0.46, 120, CGPoint(x: w * 0.86, y: h * 0.74), rotation: 24, mirrored: true)
                medallion(0.52, 100, CGPoint(x: w * 0.47, y: h * 0.90))
            }
        }
        .allowsHitTesting(false)
    }

    private func medallion(_ hue: Double, _ size: CGFloat, _ at: CGPoint,
                           rotation: Double = 0, mirrored: Bool = false) -> some View {
        ISICMedallion(tilt: tilt, baseHue: hue, size: size,
                      rotation: rotation, mirrored: mirrored, opacity: opacity)
            .position(at)
    }
}
