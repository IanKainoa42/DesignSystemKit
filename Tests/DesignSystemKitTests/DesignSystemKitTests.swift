import XCTest
import SwiftUI
@testable import DesignSystemKit

final class DesignSystemKitTests: XCTestCase {

    // MARK: - UIMetrics

    func testDefaultMetrics() {
        let m = UIMetrics()
        XCTAssertEqual(m.smallCornerRadius, 8)
        XCTAssertEqual(m.mediumCornerRadius, 12)
        XCTAssertEqual(m.largeCornerRadius, 16)
        XCTAssertEqual(m.cardCornerRadius, 12)
        XCTAssertEqual(m.largeCardCornerRadius, 16)
        XCTAssertEqual(m.defaultAnimationDuration, 0.3, accuracy: 0.0001)
        XCTAssertEqual(m.shadow.radius, 4)
        XCTAssertEqual(m.shadow.largeRadius, 8)
    }

    func testCustomMetricsOverride() {
        let m = UIMetrics(mediumCornerRadius: 99, largePadding: 40)
        XCTAssertEqual(m.mediumCornerRadius, 99)
        XCTAssertEqual(m.largePadding, 40)
        XCTAssertEqual(m.smallCornerRadius, 8) // untouched default
    }

    // MARK: - ColorTheme

    func testColorThemeDefaultsAndOverride() {
        let theme = ColorTheme()
        XCTAssertEqual(theme.primary, .blue)
        XCTAssertEqual(theme.error, .red)

        let custom = ColorTheme(primary: .red, accent: .green)
        XCTAssertEqual(custom.primary, .red)
        XCTAssertEqual(custom.accent, .green)
        XCTAssertEqual(custom.error, .red) // default preserved
    }

    func testNamedFallsBackWhenAssetMissing() {
        // No asset catalog in tests → always returns the fallback.
        XCTAssertEqual(ColorTheme.named("DS_NoSuchAsset_xyz", fallback: .pink), .pink)
    }

    // MARK: - DesignSystem configuration

    func testDesignSystemMetricsAreConfigurable() {
        let original = DesignSystem.metrics
        defer { DesignSystem.metrics = original }
        DesignSystem.metrics = UIMetrics(mediumCornerRadius: 42)
        XCTAssertEqual(DesignSystem.metrics.mediumCornerRadius, 42)
    }

    func testDesignSystemColorsAreConfigurable() {
        let original = DesignSystem.colors
        defer { DesignSystem.colors = original }
        DesignSystem.colors = ColorTheme(primary: .orange)
        XCTAssertEqual(DesignSystem.colors.primary, .orange)
    }
}
