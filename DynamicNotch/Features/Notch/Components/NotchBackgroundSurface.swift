import SwiftUI

struct NotchBackgroundSurface: View {
    @Environment(\.accessibilityReduceTransparency) private var reduceTransparency

    let topCornerRadius: CGFloat
    let bottomCornerRadius: CGFloat
    let isDynamicIsland: Bool
    let dynamicIslandCornerRadius: CGFloat
    let strokeColor: Color
    var strokeWidth: CGFloat = 2.0
    var glass: NotchGlassAppearance? = nil
    var height: CGFloat? = nil
    var baseWidth: CGFloat? = nil
    var baseHeight: CGFloat? = nil
    
    var body: some View {
        if isDynamicIsland {
            surface(DynamicIslandShape(cornerRadius: dynamicIslandCornerRadius))
        } else {
            surface(NotchShape(topCornerRadius: topCornerRadius, bottomCornerRadius: bottomCornerRadius))
        }
    }

    private func surface<S: Shape>(_ shape: S) -> some View {
        fill(shape)
            .contentShape(shape)
            .overlay {
                shape.stroke(strokeColor, lineWidth: strokeWidth)
            }
    }

    @ViewBuilder
    private func fill<S: Shape>(_ shape: S) -> some View {
        if let glass, !reduceTransparency {
            Color.clear
                .glassEffect(glass.style.glass, in: shape)
                .overlay {
                    shape.fill(LinearGradient(stops: glass.fadeStops, startPoint: .top, endPoint: .bottom))
                }
                .overlay {
                    shape.fill(.black).opacity(1 - openness)
                }
        } else {
            shape.fill(.black)
        }
    }

    private var openness: Double {
        guard let height, let baseHeight else { return 1 }
        return NotchGlassAppearance.openness(height: height, baseHeight: baseHeight)
    }
}
