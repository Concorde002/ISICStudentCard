import SwiftUI

struct ProfileView: View {
    @AppStorage("isicDarkMode") private var darkMode = false
    @State private var pushNotifications = true

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                userCard
                identitySection
                preferencesSection
                otherSection
            }
            .padding(.horizontal, 16)
            .padding(.top, 12)
            .padding(.bottom, 24)
        }
        .background(IsicTheme.screen)
    }

    // MARK: - Header

    private var header: some View {
        HStack(spacing: 12) {
            IsicLogo(size: 44)
            VStack(alignment: .leading, spacing: 3) {
                Text("ISIC Student Card")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(IsicTheme.textPrimary)
                Text("Membership N° S 123 456 789 012 X")
                    .font(.system(size: 12))
                    .foregroundStyle(IsicTheme.textSecondary)
            }
            Spacer()
        }
    }

    // MARK: - User card

    private var userCard: some View {
        HStack(spacing: 12) {
            Image("studentPhoto")
                .resizable()
                .scaledToFill()
                .frame(width: 56, height: 56)
                .clipShape(Circle())
                .overlay(Circle().stroke(IsicTheme.teal, lineWidth: 2))

            VStack(alignment: .leading, spacing: 3) {
                Text("Stanisław Tomaszewski")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(IsicTheme.textPrimary)
                Text("stanislaw.tomaszewski@gmail.com")
                    .font(.system(size: 13))
                    .foregroundStyle(IsicTheme.textSecondary)
            }
            Spacer()
            Button("Edit") {}
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(IsicTheme.teal)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(IsicTheme.card)
        )
    }

    // MARK: - Sections

    private var identitySection: some View {
        ProfileSectionCard {
            ProfileRow(icon: "globe.europe.africa.fill", title: "Country", value: "Poland")
            Divider().padding(.leading, 62)
            ProfileRow(icon: "character.book.closed.fill", title: "Language", value: "English")
        }
    }

    private var preferencesSection: some View {
        ProfileSectionCard {
            ProfileRow(icon: "moon.fill", title: "Dark Mode") {
                Toggle("", isOn: $darkMode)
                    .labelsHidden()
                    .tint(IsicTheme.teal)
            }
            Divider().padding(.leading, 62)
            ProfileRow(icon: "bell.badge.fill", title: "Push Notifications") {
                Toggle("", isOn: $pushNotifications)
                    .labelsHidden()
                    .tint(IsicTheme.teal)
            }
        }
    }

    private var otherSection: some View {
        ProfileSectionCard {
            ProfileRow(icon: "lock.shield.fill", title: "Card security")
            Divider().padding(.leading, 62)
            ProfileRow(icon: "info.circle.fill", title: "About")
            Divider().padding(.leading, 62)
            ProfileRow(icon: "questionmark.circle.fill", title: "Support")
            Divider().padding(.leading, 62)
            ProfileRow(icon: "lightbulb.fill", title: "Suggest a Discount")
            Divider().padding(.leading, 62)
            ProfileRow(icon: "star.fill", title: "Rate Us")
        }
    }
}

// MARK: - Building blocks

struct ProfileSectionCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        VStack(spacing: 0) {
            content
        }
        .background(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(IsicTheme.card)
        )
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    var value: String? = nil
    var trailing: AnyView? = nil

    init(icon: String, title: String, value: String? = nil) {
        self.icon = icon
        self.title = title
        self.value = value
        self.trailing = nil
    }

    init<TrailingContent: View>(icon: String, title: String, @ViewBuilder trailing: () -> TrailingContent) {
        self.icon = icon
        self.title = title
        self.value = nil
        self.trailing = AnyView(trailing())
    }

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 9, style: .continuous)
                    .fill(IsicTheme.teal.opacity(0.12))
                    .frame(width: 34, height: 34)
                Image(systemName: icon)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(IsicTheme.teal)
            }
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(IsicTheme.textPrimary)
            if let value {
                Text(value)
                    .font(.system(size: 14))
                    .foregroundStyle(IsicTheme.textSecondary)
            }
            Spacer()
            if let trailing {
                trailing
            } else {
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(IsicTheme.textSecondary.opacity(0.7))
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}
