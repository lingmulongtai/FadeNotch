import XCTest
@testable import DynamicNotch

@MainActor
final class LanguageDefaultsTests: XCTestCase {
    func testUnsetLanguageFollowsTheSystem() {
        XCTAssertEqual(DynamicNotchLanguage.resolved(nil), .system)
        XCTAssertEqual(DynamicNotchLanguage.resolved("unknown"), .system)
    }

    func testNotchContentSupportsJapaneseAndFallsBackToEnglish() {
        XCTAssertEqual(DynamicNotchLanguage.japanese.effectiveNotchLanguage, .japanese)
        XCTAssertEqual(DynamicNotchLanguage.korean.effectiveNotchLanguage, .english)
        XCTAssertEqual(L10n.string("notch.onboarding.finish", language: .japanese), "完了")
    }

    func testEnglishShowsNoCyrillic() throws {
        let path = try XCTUnwrap(Bundle.main.path(forResource: "Localizable", ofType: "strings", inDirectory: nil, forLocalization: "en"))
        let strings = try XCTUnwrap(NSDictionary(contentsOfFile: path) as? [String: String])
        let cyrillic = strings.filter { ($0.key + $0.value).range(of: "\\p{Cyrillic}", options: .regularExpression) != nil }
        XCTAssertEqual(cyrillic, [:])
    }
}
