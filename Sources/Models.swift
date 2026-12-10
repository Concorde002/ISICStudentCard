import SwiftUI

struct Offer: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let discountCount: Int
    let categories: [String]
    /// SF Symbol used for the brand-style thumbnail.
    let symbol: String
    /// Gradient colors for the thumbnail.
    let colors: [Color]
    /// Shows the orange "Limited Offers" badge.
    let limited: Bool
    let place: String
    let address: String
}

enum SampleData {
    static let categories = [
        "All", "Books", "Restaurant", "Fast-food", "Hotel",
        "Airline", "Music", "Fitness", "Cinema", "Coffee"
    ]

    static let offers: [Offer] = [
        Offer(
            title: "Dobrovsky Books",
            subtitle: "10% Off all books and other assortments",
            discountCount: 3,
            categories: ["Books", "Magazines"],
            symbol: "books.vertical.fill",
            colors: [Color(red: 0.35, green: 0.32, blue: 0.62), Color(red: 0.22, green: 0.19, blue: 0.45)],
            limited: false,
            place: "OC Billa labut'",
            address: "Na Poříčí 1068/23, Prague, Czechia"
        ),
        Offer(
            title: "Emirates",
            subtitle: "Special Student Fares with ISIC",
            discountCount: 1,
            categories: ["Airline", "Tickets"],
            symbol: "airplane",
            colors: [Color(red: 0.16, green: 0.35, blue: 0.62), Color(red: 0.09, green: 0.20, blue: 0.40)],
            limited: false,
            place: "Emirates Student Desk",
            address: "Available at participating airports worldwide"
        ),
        Offer(
            title: "McDonald's",
            subtitle: "2x Cheeseburger and a small drink for 65 CZK",
            discountCount: 5,
            categories: ["Fast-food", "Snackbar"],
            symbol: "takeoutbag.and.cup.and.straw.fill",
            colors: [Color(red: 0.86, green: 0.30, blue: 0.13), Color(red: 0.62, green: 0.16, blue: 0.08)],
            limited: true,
            place: "McDonald's Wenceslas Square",
            address: "Václavské náměstí 370/35, Prague, Czechia"
        ),
        Offer(
            title: "Hotels.com",
            subtitle: "Up to 10% off hotels with Student discount",
            discountCount: 4,
            categories: ["Hotel", "Travel"],
            symbol: "bed.double.fill",
            colors: [Color(red: 0.20, green: 0.45, blue: 0.50), Color(red: 0.10, green: 0.28, blue: 0.34)],
            limited: false,
            place: "Hotels.com",
            address: "Available worldwide"
        ),
        Offer(
            title: "Cinemax",
            subtitle: "Weekday movie tickets for 130 CZK",
            discountCount: 2,
            categories: ["Cinema", "Movies"],
            symbol: "film.fill",
            colors: [Color(red: 0.55, green: 0.20, blue: 0.45), Color(red: 0.35, green: 0.10, blue: 0.30)],
            limited: false,
            place: "Cinemax Karlín",
            address: "Táborská 2, Prague 7, Czechia"
        ),
        Offer(
            title: "Spotify",
            subtitle: "50% off Premium student plan",
            discountCount: 1,
            categories: ["Music", "Streaming"],
            symbol: "music.note",
            colors: [Color(red: 0.13, green: 0.60, blue: 0.42), Color(red: 0.05, green: 0.35, blue: 0.25)],
            limited: false,
            place: "Spotify",
            address: "Available worldwide"
        )
    ]
}

/// Brand-styled thumbnail used in place of a store photo.
struct OfferThumb: View {
    let offer: Offer
    var size: CGFloat = 84

    var body: some View {
        ZStack {
            LinearGradient(
                colors: offer.colors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            Image(systemName: offer.symbol)
                .font(.system(size: size * 0.38, weight: .semibold))
                .foregroundStyle(.white.opacity(0.92))
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.18, style: .continuous))
    }
}
