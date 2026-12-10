import SwiftUI

/// Central place for the ISIC brand colors and shared styles.
enum IsicTheme {
    /// Primary ISIC teal (#45B3A6).
    static let teal = Color(red: 0.271, green: 0.702, blue: 0.651)
    /// Slightly darker teal used for accents on the card.
    static let tealDark = Color(red: 0.165, green: 0.545, blue: 0.505)
    /// Deep teal used for the card number strip.
    static let tealDeep = Color(red: 0.11, green: 0.42, blue: 0.39)
    /// Near-black bar on the "Show Card" screen.
    static let darkBar = Color(red: 0.106, green: 0.106, blue: 0.118)
    /// Orange badge ("Limited Offers").
    static let badgeOrange = Color(red: 0.906, green: 0.639, blue: 0.235)
    /// Green "valid" dot.
    static let validGreen = Color(red: 0.204, green: 0.78, blue: 0.349)

    // Adaptive colors (light / dark mode aware).
    static let screen = Color(uiColor: .systemGroupedBackground)
    static let card = Color(uiColor: .secondarySystemGroupedBackground)
    static let field = Color(uiColor: .systemBackground)
    static let textPrimary = Color(uiColor: .label)
    static let textSecondary = Color(uiColor: .secondaryLabel)
    static let separator = Color(uiColor: .separator)
}

/// Small teal/white logo block: circle with "ISIC" + stacked tagline.
struct IsicLogo: View {
    var size: CGFloat = 46
    /// When `true` the text is white (for use on teal backgrounds).
    var onTeal: Bool = false

    var body: some View {
        HStack(spacing: size * 0.22) {
            ZStack {
                Circle()
                    .fill(onTeal ? Color.white : IsicTheme.teal)
                Text("ISIC")
                    .font(.system(size: size * 0.30, weight: .heavy, design: .rounded))
                    .foregroundStyle(onTeal ? IsicTheme.teal : Color.white)
            }
            .frame(width: size, height: size)

            VStack(alignment: .leading, spacing: size * 0.015) {
                Text("INTERNATIONAL")
                    .font(.system(size: size * 0.165, weight: .bold))
                Text("STUDENT")
                    .font(.system(size: size * 0.225, weight: .heavy))
                Text("IDENTITY CARD")
                    .font(.system(size: size * 0.165, weight: .bold))
            }
            .foregroundStyle(onTeal ? Color.white : IsicTheme.tealDark)
        }
    }
}

/// Rounded pill used for category / discount chips.
struct PillView: View {
    let text: String
    var icon: String? = nil
    var tint: Color = IsicTheme.teal
    var background: Color = IsicTheme.teal.opacity(0.12)

    var body: some View {
        HStack(spacing: 5) {
            if let icon {
                Image(systemName: icon)
                    .font(.system(size: 11, weight: .semibold))
            }
            Text(text)
                .font(.system(size: 12, weight: .semibold))
        }
        .foregroundStyle(tint)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Capsule().fill(background))
    }
}
