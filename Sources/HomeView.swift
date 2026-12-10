import SwiftUI

struct HomeView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                header
                searchField
                validBanner
                popularSection
                categoriesSection
            }
            .padding(.horizontal, 16)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .background(IsicTheme.screen)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Hi, John 👋")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(IsicTheme.textPrimary)
                Text("What would you like to do today?")
                    .font(.subheadline)
                    .foregroundStyle(IsicTheme.textSecondary)
            }
            Spacer()
            ZStack {
                Circle()
                    .fill(IsicTheme.teal.opacity(0.15))
                Image(systemName: "bell")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(IsicTheme.teal)
            }
            .frame(width: 40, height: 40)
        }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(IsicTheme.textSecondary)
            Text("Search discounts, stores, offers…")
                .foregroundStyle(IsicTheme.textSecondary)
        }
        .font(.system(size: 15))
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(IsicTheme.card)
        )
    }

    private var validBanner: some View {
        HStack(spacing: 12) {
            IsicLogo(size: 38, onTeal: true)
            VStack(alignment: .leading, spacing: 3) {
                Text("Your card is valid")
                    .font(.system(size: 15, weight: .semibold))
                Text("until 12 / 2027")
                    .font(.system(size: 13))
                    .opacity(0.85)
            }
            .foregroundStyle(.white)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(.white.opacity(0.8))
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(LinearGradient(
                    colors: [IsicTheme.teal, IsicTheme.tealDark],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
        )
    }

    private var popularSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Popular in Prague")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(IsicTheme.textPrimary)
                Spacer()
                Button("See All") {}
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(IsicTheme.teal)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(SampleData.offers) { offer in
                        MiniOfferCard(offer: offer)
                    }
                }
            }
        }
    }

    private var categoriesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Browse categories")
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(IsicTheme.textPrimary)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(SampleData.categories.dropFirst(), id: \.self) { category in
                    CategoryTile(name: category)
                }
            }
        }
    }
}

struct MiniOfferCard: View {
    let offer: Offer

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            OfferThumb(offer: offer, size: 150)
                .frame(width: 150, height: 96)
            Text(offer.title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(IsicTheme.textPrimary)
                .lineLimit(1)
            Text("\(offer.discountCount) discounts")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(IsicTheme.teal)
        }
        .frame(width: 150, alignment: .leading)
    }
}

struct CategoryTile: View {
    let name: String

    private var symbol: String {
        switch name {
        case "Books": return "books.vertical.fill"
        case "Restaurant": return "fork.knife"
        case "Fast-food": return "takeoutbag.and.cup.and.straw.fill"
        case "Hotel": return "bed.double.fill"
        case "Airline": return "airplane"
        case "Music": return "music.note"
        case "Fitness": return "figure.run"
        case "Cinema": return "film.fill"
        case "Coffee": return "cup.and.saucer.fill"
        default: return "tag.fill"
        }
    }

    var body: some View {
        HStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(IsicTheme.teal.opacity(0.14))
                    .frame(width: 36, height: 36)
                Image(systemName: symbol)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(IsicTheme.teal)
            }
            Text(name)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(IsicTheme.textPrimary)
                .lineLimit(1)
            Spacer()
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(IsicTheme.card)
        )
    }
}
