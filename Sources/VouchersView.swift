import SwiftUI

struct Voucher: Identifiable {
    let id = UUID()
    let store: String
    let title: String
    let code: String
    let validUntil: String
    let symbol: String
    let colors: [Color]
    let active: Bool
}

enum VoucherData {
    static let all: [Voucher] = [
        Voucher(
            store: "McDonald's",
            title: "2x Cheeseburger + small drink for 65 CZK",
            code: "ISIC-MCD-65",
            validUntil: "31. 12. 2026",
            symbol: "takeoutbag.and.cup.and.straw.fill",
            colors: [Color(red: 0.86, green: 0.30, blue: 0.13), Color(red: 0.62, green: 0.16, blue: 0.08)],
            active: true
        ),
        Voucher(
            store: "Dobrovsky Books",
            title: "10% off all books and assortments",
            code: "ISIC-BOOK-10",
            validUntil: "28. 2. 2027",
            symbol: "books.vertical.fill",
            colors: [Color(red: 0.35, green: 0.32, blue: 0.62), Color(red: 0.22, green: 0.19, blue: 0.45)],
            active: true
        ),
        Voucher(
            store: "Emirates",
            title: "Special student fare discount",
            code: "ISIC-EMX-STU",
            validUntil: "30. 6. 2027",
            symbol: "airplane",
            colors: [Color(red: 0.16, green: 0.35, blue: 0.62), Color(red: 0.09, green: 0.20, blue: 0.40)],
            active: true
        ),
        Voucher(
            store: "Cinemax",
            title: "Weekday movie ticket for 130 CZK",
            code: "ISIC-CINE-130",
            validUntil: "30. 9. 2026",
            symbol: "film.fill",
            colors: [Color(red: 0.55, green: 0.20, blue: 0.45), Color(red: 0.35, green: 0.10, blue: 0.30)],
            active: false
        )
    ]
}

struct VouchersView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                header
                voucherList
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 24)
        }
        .background(IsicTheme.screen)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("My Vouchers")
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(IsicTheme.textPrimary)
            Text("Tap a code to copy it, then show it in the store.")
                .font(.subheadline)
                .foregroundStyle(IsicTheme.textSecondary)
        }
    }

    private var voucherList: some View {
        VStack(spacing: 12) {
            ForEach(VoucherData.all) { voucher in
                VoucherCard(voucher: voucher)
            }
        }
    }
}

struct VoucherCard: View {
    let voucher: Voucher
    @State private var copied = false

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(LinearGradient(
                        colors: voucher.colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                Image(systemName: voucher.symbol)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.92))
            }
            .frame(width: 52, height: 52)

            VStack(alignment: .leading, spacing: 4) {
                Text(voucher.store)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(IsicTheme.textPrimary)
                Text(voucher.title)
                    .font(.system(size: 13))
                    .foregroundStyle(IsicTheme.textSecondary)
                    .lineLimit(2)
                HStack(spacing: 8) {
                    Button {
                        copied = true
                    } label: {
                        Text(voucher.code)
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundStyle(copied ? .white : IsicTheme.teal)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(
                                RoundedRectangle(cornerRadius: 7, style: .continuous)
                                    .fill(copied ? IsicTheme.teal : IsicTheme.teal.opacity(0.12))
                            )
                    }
                    .buttonStyle(.plain)
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            copied = false
                        }
                    }
                    Text("•")
                        .foregroundStyle(IsicTheme.textSecondary)
                    Text(voucher.active ? "until \(voucher.validUntil)" : "expired \(voucher.validUntil)")
                        .font(.system(size: 11))
                        .foregroundStyle(IsicTheme.textSecondary)
                }
            }
            Spacer()
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(IsicTheme.card.opacity(voucher.active ? 1 : 0.6))
        )
    }
}
