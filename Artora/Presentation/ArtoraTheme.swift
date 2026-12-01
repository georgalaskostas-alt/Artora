import SwiftUI

enum ArtoraTheme {
    static let ink = Color(red: 0.13, green: 0.20, blue: 0.23)
    static let paper = Color(red: 0.98, green: 0.97, blue: 0.94)
    static let accent = Color(red: 0.18, green: 0.46, blue: 0.42)
    static let soft = Color(red: 0.90, green: 0.94, blue: 0.90)
    static let forest = Color(red: 0.10, green: 0.24, blue: 0.21)
    static let gold = Color(red: 0.72, green: 0.55, blue: 0.29)
    static let muted = Color(red: 0.32, green: 0.37, blue: 0.35)
    static let surface = Color.white
    static let line = Color(red: 0.87, green: 0.86, blue: 0.81)
    static let onAccent = Color.white

    enum Space {
        static let small: CGFloat = 8
        static let medium: CGFloat = 16
        static let large: CGFloat = 24
        static let page: CGFloat = 22
    }
    enum Radius {
        static let control: CGFloat = 14
        static let card: CGFloat = 22
        static let hero: CGFloat = 28
    }
    static let display = Font.system(.largeTitle, design: .serif).weight(.bold)
    static let heading = Font.system(.title2, design: .serif).weight(.semibold)
    static let body = Font.body
    static let eyebrow = Font.caption.weight(.semibold)
}

struct ArtoraCardModifier: ViewModifier {
    var featured = false
    func body(content: Content) -> some View {
        content
            .padding(ArtoraTheme.Space.medium)
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(ArtoraTheme.ink)
            .background(featured ? ArtoraTheme.soft : ArtoraTheme.surface,
                        in: RoundedRectangle(cornerRadius: ArtoraTheme.Radius.card))
            .overlay {
                RoundedRectangle(cornerRadius: ArtoraTheme.Radius.card)
                    .strokeBorder(ArtoraTheme.line, lineWidth: 1)
                    .allowsHitTesting(false)
            }
    }
}

extension View {
    func artoraCard(featured: Bool = false) -> some View {
        modifier(ArtoraCardModifier(featured: featured))
    }
}

struct ArtoraPrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var enabled
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(ArtoraTheme.onAccent)
            .padding(.horizontal, ArtoraTheme.Space.medium)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(ArtoraTheme.forest, in: RoundedRectangle(cornerRadius: ArtoraTheme.Radius.control))
            .opacity(enabled ? (configuration.isPressed ? 0.82 : 1) : 0.5)
    }
}

struct ArtoraSectionHeading: View {
    let title: String
    var subtitle: String? = nil
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title).font(ArtoraTheme.heading).foregroundStyle(ArtoraTheme.ink)
                .accessibilityAddTraits(.isHeader)
            if let subtitle {
                Text(subtitle).font(.subheadline).foregroundStyle(ArtoraTheme.muted)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

extension View {
    func artoraNavigationSurface() -> some View {
        self.toolbarBackground(ArtoraTheme.paper, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
    }
}
