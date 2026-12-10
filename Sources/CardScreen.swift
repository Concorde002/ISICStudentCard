import SwiftUI

/// "Show Card" tab: dark VALID bar with live timestamp, the teal ISIC
/// card, and swipeable pages.
struct CardScreen: View {
    @State private var page = 0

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
                CardFrontView()
                    .tag(0)
                CardBackView()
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
    }
}

// MARK: - Card front

struct CardFrontView: View {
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
                    Text("John Smith")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white)
                    Text("International University")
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
                    if let qr = QRGenerator.image(for: "ISIC:S123456789012X:JOHN SMITH:12/2027", scale: 4) {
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
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(LinearGradient(
                    colors: [IsicTheme.teal, IsicTheme.tealDark],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
        )
        .padding(.horizontal, 2)
    }
}

// MARK: - Card back

struct CardBackView: View {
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
                backRow("Cardholder", "John Smith")
                backRow("University", "International University")
                backRow("Country", "Czech Republic")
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
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(LinearGradient(
                    colors: [IsicTheme.tealDark, IsicTheme.tealDeep],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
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
