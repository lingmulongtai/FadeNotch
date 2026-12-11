import SwiftUI

enum NotchGlassStyle: String, CaseIterable {
    case clear
    case frosted

    var title: LocalizedStringKey {
        switch self {
        case .clear:
            return "settings.notch.glass.style.clear"
        case .frosted:
            return "settings.notch.glass.style.frosted"
        }
    }

    var glass: Glass {
        switch self {
        case .clear:
            return .clear
        case .frosted:
            return .regular
        }
    }
}

/// How the open notch looks: glass at the bottom that fades into the black of the hardware notch at the top.
struct NotchGlassAppearance: Equatable {
    static let tintRange: ClosedRange<Double> = 0...1
    static let fadeLengthRange: ClosedRange<Double> = 0.5...1.5
    static let contentShadowRange: ClosedRange<Double> = 0...1

    /// Height the notch grows before the glass is fully revealed.
    private static let revealDistance: CGFloat = 48
    /// Full tint stays slightly translucent.
    private static let maximumTintOpacity = 0.92
    /// Black opacity by relative height, from the top edge down.
    private static let fadeCurve: [(location: Double, opacity: Double)] = [
        (0, 1), (0.19, 0.93), (0.35, 0.82), (0.49, 0.52), (0.56, 0.35),
        (0.63, 0.20), (0.70, 0.09), (0.77, 0.05), (0.90, 0)
    ]

    var style: NotchGlassStyle = .clear
    var tint: Double = 0
    var fadeLength: Double = 1
    var contentShadow: Double = 0.45

    static func clamp(_ value: Double, to range: ClosedRange<Double>) -> Double {
        min(max(value, range.lowerBound), range.upperBound)
    }

    /// 0 while the notch is closed (solid black), 1 once it is open (full glass).
    static func openness(height: CGFloat, baseHeight: CGFloat) -> Double {
        Double(min(max((height - baseHeight) / revealDistance, 0), 1))
    }

    var fadeStops: [Gradient.Stop] {
        Self.fadeCurve.map { point in
            Gradient.Stop(
                color: .black.opacity(point.opacity + (1 - point.opacity) * tint * Self.maximumTintOpacity),
                location: min(point.location * fadeLength, 1)
            )
        }
    }
}
