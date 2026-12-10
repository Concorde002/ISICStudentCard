import SwiftUI

struct DiscountsView: View {
    @State private var query = ""
    @State private var selectedCategory = "All"
    @State private var showMap = false
    @State private var favorites: Set<UUID> = []

    private var filtered: [Offer] {
        SampleData.offers.filter { offer in
            (selectedCategory == "All" || offer.categories.contains(selectedCategory)) &&
            (query.isEmpty || offer.title.localizedCaseInsensitiveContains(query) ||
             offer.subtitle.localizedCaseInsensitiveContains(query))
        }
    }

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottomTrailing) {
                ScrollView {
                    VStack(spacing: 0) {
                        header
                        categoryRow
                        offerList
                    }
                }
                .background(IsicTheme.screen)

                mapButton
            }
            .fullScreenCover(isPresented: $showMap) {
                MapScreen()
            }
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    // MARK: - Teal header

    private var header: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Discounts")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)

            HStack(spacing: 10) {
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(IsicTheme.textSecondary)
                    Text("All discounts • Prague")
                        .foregroundStyle(query.isEmpty ? IsicTheme.textSecondary : IsicTheme.textPrimary)
                    if !query.isEmpty {
                        Spacer()
                        Button {
                            query = ""
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundStyle(IsicTheme.textSecondary)
                        }
                    }
                }
                .font(.system(size: 15))
                .padding(.horizontal, 14)
                .padding(.vertical, 11)
                .background(
                    RoundedRectangle(cornerRadius: 13, style: .continuous)
                        .fill(Color(uiColor: .systemBackground))
                )

                Button {
                    showMap = false
                } label: {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(IsicTheme.teal)
                        .frame(width: 42, height: 42)
                        .background(
                            RoundedRectangle(cornerRadius: 13, style: .continuous)
                                .fill(Color(uiColor: .systemBackground))
                        )
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.top, 12)
        .padding(.bottom, 14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(IsicTheme.teal)
    }

    // MARK: - Category pills

    private var categoryRow: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(SampleData.categories, id: \.self) { category in
                    let isSelected = category == selectedCategory
                    Button {
                        selectedCategory = category
                    } label: {
                        Text(category)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundStyle(isSelected ? .white : IsicTheme.textPrimary)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 8)
                            .background(
                                Capsule().fill(isSelected ? IsicTheme.teal : IsicTheme.card)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
        }
    }

    // MARK: - Offer list

    private var offerList: some View {
        VStack(spacing: 12) {
            ForEach(filtered) { offer in
                NavigationLink {
                    OfferDetailView(offer: offer)
                } label: {
                    OfferCard(
                        offer: offer,
                        isFavorite: favorites.contains(offer.id)
                    )
                }
                .buttonStyle(.plain)
            }
            if filtered.isEmpty {
                VStack(spacing: 10) {
                    Image(systemName: "magnifyingglass")
                        .font(.system(size: 30))
                        .foregroundStyle(IsicTheme.textSecondary)
                    Text("No discounts found")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(IsicTheme.textSecondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.top, 60)
            }
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 90)
    }

    // MARK: - Floating map button

    private var mapButton: some View {
        Button {
            showMap = true
        } label: {
            ZStack {
                Circle()
                    .fill(IsicTheme.teal)
                    .frame(width: 56, height: 56)
                    .shadow(color: IsicTheme.teal.opacity(0.45), radius: 8, y: 4)
                Image(systemName: "map.fill")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
            }
        }
        .padding(.trailing, 16)
        .padding(.bottom, 14)
    }
}

// MARK: - Offer card

struct OfferCard: View {
    let offer: Offer
    let isFavorite: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            OfferThumb(offer: offer)
            VStack(alignment: .leading, spacing: 6) {
                HStack(alignment: .top) {
                    Text(offer.title)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(IsicTheme.textPrimary)
                    Spacer()
                    Button {
                    } label: {
                        Image(systemName: isFavorite ? "heart.fill" : "heart")
                            .font(.system(size: 16))
                            .foregroundStyle(isFavorite ? .red : IsicTheme.textSecondary)
                    }
                }
                Text(offer.subtitle)
                    .font(.system(size: 13))
                    .foregroundStyle(IsicTheme.textSecondary)
                    .lineLimit(2)

                HStack(spacing: 6) {
                    ForEach(offer.categories, id: \.self) { category in
                        PillView(text: category)
                    }
                }

                HStack {
                    Text("\(offer.discountCount) discounts")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(IsicTheme.teal)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Capsule().fill(IsicTheme.teal.opacity(0.12)))
                    Spacer()
                    if offer.limited {
                        Text("Limited Offers")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Capsule().fill(IsicTheme.badgeOrange))
                    }
                }
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(IsicTheme.card)
        )
    }
}

// MARK: - Offer detail

struct OfferDetailView: View {
    let offer: Offer

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ZStack {
                    LinearGradient(
                        colors: offer.colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(systemName: offer.symbol)
                        .font(.system(size: 72, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.92))
                }
                .frame(height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(offer.title)
                            .font(.system(size: 22, weight: .bold))
                            .foregroundStyle(IsicTheme.textPrimary)
                        Spacer()
                        Text("\(offer.discountCount) discounts")
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(IsicTheme.teal)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 5)
                            .background(Capsule().fill(IsicTheme.teal.opacity(0.12)))
                    }
                    Text(offer.subtitle)
                        .font(.system(size: 15))
                        .foregroundStyle(IsicTheme.textSecondary)

                    HStack(spacing: 8) {
                        Image(systemName: "mappin.circle.fill")
                            .foregroundStyle(IsicTheme.teal)
                        VStack(alignment: .leading, spacing: 1) {
                            Text(offer.place)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundStyle(IsicTheme.textPrimary)
                            Text(offer.address)
                                .font(.system(size: 12))
                                .foregroundStyle(IsicTheme.textSecondary)
                        }
                    }

                    Text("Show your ISIC card at the register to claim this offer. Valid for all students with an active ISIC card.")
                        .font(.system(size: 13))
                        .foregroundStyle(IsicTheme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)

                    Button {} label: {
                        HStack {
                            Image(systemName: "location.fill")
                            Text("Navigate")
                        }
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(IsicTheme.teal)
                        )
                    }
                    .buttonStyle(.plain)
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(IsicTheme.card)
                )
            }
            .padding(16)
        }
        .background(IsicTheme.screen)
        .navigationTitle(offer.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                IsicLogo(size: 30)
            }
        }
    }
}
