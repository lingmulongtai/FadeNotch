import SwiftUI

struct NotchGlassSettingsCard: View {
    @ObservedObject var applicationSettings: ApplicationSettingsStore

    var body: some View {
        SettingsCard(title: "settings.notch.glass.card.title") {
            NotchGlassPreview(appearance: applicationSettings.notchGlassAppearance)

            SettingsToggleRow(
                title: "settings.notch.glass.enabled.title",
                description: "settings.notch.glass.enabled.desc",
                systemImage: "drop.fill",
                color: .blue,
                isOn: $applicationSettings.isNotchGlassEnabled,
                accessibilityIdentifier: "settings.notch.glass.enabled"
            )

            Group {
                Divider().opacity(0.6)

                SettingsMenuRow(
                    title: "settings.notch.glass.style.title",
                    description: "settings.notch.glass.style.desc",
                    options: Array(NotchGlassStyle.allCases),
                    optionTitle: { $0.title },
                    accessibilityIdentifier: "settings.notch.glass.style",
                    selection: $applicationSettings.notchGlassStyle
                )

                Divider().opacity(0.6)

                percentRow(
                    title: "settings.notch.glass.tint.title",
                    description: "settings.notch.glass.tint.desc",
                    range: NotchGlassAppearance.tintRange,
                    accessibilityIdentifier: "settings.notch.glass.tint",
                    value: $applicationSettings.notchGlassTint
                )

                Divider().opacity(0.6)

                percentRow(
                    title: "settings.notch.glass.fadeLength.title",
                    description: "settings.notch.glass.fadeLength.desc",
                    range: NotchGlassAppearance.fadeLengthRange,
                    accessibilityIdentifier: "settings.notch.glass.fadeLength",
                    value: $applicationSettings.notchGlassFadeLength
                )

                Divider().opacity(0.6)

                percentRow(
                    title: "settings.notch.glass.contentShadow.title",
                    description: "settings.notch.glass.contentShadow.desc",
                    range: NotchGlassAppearance.contentShadowRange,
                    accessibilityIdentifier: "settings.notch.glass.contentShadow",
                    value: $applicationSettings.notchGlassContentShadow
                )
            }
            .disabled(!applicationSettings.isNotchGlassEnabled)
            .opacity(applicationSettings.isNotchGlassEnabled ? 1 : 0.5)
        }
    }

    private func percentRow(
        title: LocalizedStringKey,
        description: LocalizedStringKey,
        range: ClosedRange<Double>,
        accessibilityIdentifier: String,
        value: Binding<Double>
    ) -> some View {
        SettingsSliderRow(
            title: title,
            description: description,
            range: (range.lowerBound * 100)...(range.upperBound * 100),
            step: 1,
            fractionLength: 0,
            suffix: "%",
            accessibilityIdentifier: accessibilityIdentifier,
            value: Binding(
                get: { (value.wrappedValue * 100).rounded() },
                set: { value.wrappedValue = $0 / 100 }
            )
        )
    }
}

/// Draws the real notch surface over a wallpaper so every slider shows its effect right away.
private struct NotchGlassPreview: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    let appearance: NotchGlassAppearance?

    var body: some View {
        Image(colorScheme == .dark ? "backgroundDark" : "backgroundLight")
            .resizable()
            .scaledToFill()
            .frame(maxWidth: .infinity)
            .frame(height: 190)
            .overlay(alignment: .top) {
                NotchBackgroundSurface(
                    topCornerRadius: 14,
                    bottomCornerRadius: 34,
                    isDynamicIsland: false,
                    dynamicIslandCornerRadius: 0,
                    strokeColor: .clear,
                    glass: appearance
                )
                .overlay { sampleContent }
                .environment(\.colorScheme, .dark)
                .frame(width: 340, height: 155)
            }
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .accessibilityHidden(true)
    }

    private var sampleContent: some View {
        VStack(spacing: 16) {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 9)
                    .fill(LinearGradient(colors: [.orange, .pink, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 42, height: 42)
                VStack(alignment: .leading, spacing: 5) {
                    Capsule().fill(.white).frame(width: 90, height: 8)
                    Capsule().fill(.white.opacity(0.5)).frame(width: 60, height: 7)
                }
                Spacer()
            }
            Capsule().fill(.white.opacity(0.35)).frame(height: 5)
            HStack(spacing: 34) {
                Image(systemName: "backward.fill")
                Image(systemName: "play.fill").font(.title)
                Image(systemName: "forward.fill")
            }
            .font(.title3)
        }
        .foregroundStyle(.white)
        .shadow(color: .black.opacity(shadowOpacity), radius: 3)
        .padding(.horizontal, 34)
    }

    private var shadowOpacity: Double {
        reduceTransparency ? 0 : appearance?.contentShadow ?? 0
    }
}
