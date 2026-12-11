import XCTest
import SwiftUI
@testable import DynamicNotch

@MainActor
final class NotchGlassAppearanceTests: XCTestCase {
    func testOpennessFollowsHeightAndStaysInRange() {
        XCTAssertEqual(NotchGlassAppearance.openness(height: 20, baseHeight: 32), 0)
        XCTAssertEqual(NotchGlassAppearance.openness(height: 32, baseHeight: 32), 0)
        XCTAssertEqual(NotchGlassAppearance.openness(height: 56, baseHeight: 32), 0.5, accuracy: 0.001)
        XCTAssertEqual(NotchGlassAppearance.openness(height: 80, baseHeight: 32), 1)
        XCTAssertEqual(NotchGlassAppearance.openness(height: 300, baseHeight: 32), 1)
    }

    func testFadeStartsBlackAndEndsAtTheTint() {
        XCTAssertEqual(opacities(NotchGlassAppearance()).first ?? 0, 1, accuracy: 0.001)
        XCTAssertEqual(opacities(NotchGlassAppearance()).last ?? 1, 0, accuracy: 0.001)
        XCTAssertEqual(opacities(NotchGlassAppearance(tint: 1)).last ?? 0, 0.92, accuracy: 0.001)
    }

    func testFadeStopsStayOrderedAtEveryLength() {
        for length in [0.5, 1, 1.5] {
            let appearance = NotchGlassAppearance(tint: 0.3, fadeLength: length)
            let locations = appearance.fadeStops.map(\.location)
            XCTAssertEqual(locations, locations.sorted())
            XCTAssertLessThanOrEqual(locations.last ?? 2, 1)
            XCTAssertEqual(opacities(appearance), opacities(appearance).sorted(by: >))
        }
    }

    private func opacities(_ appearance: NotchGlassAppearance) -> [Double] {
        appearance.fadeStops.map { Double($0.color.resolve(in: EnvironmentValues()).opacity) }
    }
}
