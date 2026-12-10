import SwiftUI

@main
struct ISICApp: App {
    @AppStorage("isicDarkMode") private var darkMode = false

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .preferredColorScheme(darkMode ? .dark : .light)
        }
    }
}

enum AppTab: Int, CaseIterable {
    case home
    case discounts
    case card
    case vouchers
    case more

    var title: String {
        switch self {
        case .home: return "Home"
        case .discounts: return "Discounts"
        case .card: return "Show Card"
        case .vouchers: return "Vouchers"
        case .more: return "More"
        }
    }

    var icon: String {
        switch self {
        case .home: return "house"
        case .discounts: return "tag"
        case .card: return "creditcard"
        case .vouchers: return "ticket"
        case .more: return "ellipsis"
        }
    }
}

/// Root container with a custom tab bar so the middle "Show Card"
/// tab can be a raised teal circle like in the real app.
struct RootTabView: View {
    @State private var selection: AppTab = .home

    var body: some View {
        VStack(spacing: 0) {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            CustomTabBar(selection: $selection)
        }
    }

    @ViewBuilder
    private var content: some View {
        switch selection {
        case .home: HomeView()
        case .discounts: DiscountsView()
        case .card: CardScreen()
        case .vouchers: VouchersView()
        case .more: ProfileView()
        }
    }
}

struct CustomTabBar: View {
    @Binding var selection: AppTab

    var body: some View {
        HStack(spacing: 0) {
            tabItem(.home)
            tabItem(.discounts)
            centerItem
            tabItem(.vouchers)
            tabItem(.more)
        }
        .padding(.horizontal, 6)
        .padding(.top, 8)
        .padding(.bottom, 4)
        .background(.bar)
    }

    private func tabItem(_ tab: AppTab) -> some View {
        Button {
            selection = tab
        } label: {
            VStack(spacing: 3) {
                Image(systemName: tab.icon)
                    .font(.system(size: 19, weight: .medium))
                Text(tab.title)
                    .font(.system(size: 10, weight: .medium))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(selection == tab ? IsicTheme.teal : Color(uiColor: .secondaryLabel))
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }

    private var centerItem: some View {
        Button {
            selection = .card
        } label: {
            ZStack {
                Circle()
                    .fill(LinearGradient(
                        colors: [IsicTheme.teal, IsicTheme.tealDark],
                        startPoint: .top,
                        endPoint: .bottom
                    ))
                    .frame(width: 54, height: 54)
                    .shadow(color: IsicTheme.teal.opacity(0.45), radius: 8, y: 4)
                Image(systemName: "creditcard")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundStyle(.white)
            }
            .frame(maxWidth: .infinity)
            .offset(y: -24)
        }
        .buttonStyle(.plain)
    }
}
