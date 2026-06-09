import SwiftUI

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// Configurable design tokens — colors and UI metrics — shared across apps.
///
/// Extracted from CheerCenter's `AppConfiguration` (the generic `Colors` + `UI` parts;
/// cheer-domain config like difficulty/scoring stayed in the app). Set `DesignSystem.colors`
/// and `DesignSystem.metrics` once at app launch to apply your brand; defaults are sensible
/// system values.
public enum DesignSystem {
    /// The active color theme. Override at launch, e.g. from your asset catalog:
    /// `DesignSystem.colors = ColorTheme(primary: ColorTheme.named("Brand", fallback: .blue))`.
    public static var colors = ColorTheme()

    /// The active UI metrics (corner radii, paddings, shadow).
    public static var metrics = UIMetrics()
}

// MARK: - Color Theme

/// Semantic color palette. Defaults mirror CheerCenter's fallback values.
public struct ColorTheme {
    // Brand
    public var primary: Color
    public var secondary: Color
    public var accent: Color
    // Semantic
    public var success: Color
    public var warning: Color
    public var error: Color
    public var info: Color
    public var gold: Color
    // Backgrounds
    public var background: Color
    public var secondaryBackground: Color
    public var tertiaryBackground: Color
    public var cardBackground: Color
    // Text
    public var text: Color
    public var secondaryText: Color
    public var tertiaryText: Color
    public var placeholderText: Color
    // Borders
    public var border: Color
    public var secondaryBorder: Color

    public init(
        primary: Color = .blue,
        secondary: Color = .gray,
        accent: Color = .purple,
        success: Color = .green,
        warning: Color = .orange,
        error: Color = .red,
        info: Color = .blue,
        gold: Color = .yellow,
        background: Color = ColorTheme.defaultBackground,
        secondaryBackground: Color = Color.secondary.opacity(0.1),
        tertiaryBackground: Color = Color.gray.opacity(0.2),
        cardBackground: Color = ColorTheme.defaultCardBackground,
        text: Color = .primary,
        secondaryText: Color = .secondary,
        tertiaryText: Color = .gray,
        placeholderText: Color = Color.gray.opacity(0.6),
        border: Color = Color.gray.opacity(0.3),
        secondaryBorder: Color = Color.gray.opacity(0.5)
    ) {
        self.primary = primary
        self.secondary = secondary
        self.accent = accent
        self.success = success
        self.warning = warning
        self.error = error
        self.info = info
        self.gold = gold
        self.background = background
        self.secondaryBackground = secondaryBackground
        self.tertiaryBackground = tertiaryBackground
        self.cardBackground = cardBackground
        self.text = text
        self.secondaryText = secondaryText
        self.tertiaryText = tertiaryText
        self.placeholderText = placeholderText
        self.border = border
        self.secondaryBorder = secondaryBorder
    }

    /// Platform default window/page background (`systemBackground` on iOS).
    public static var defaultBackground: Color {
        #if canImport(UIKit)
        Color(uiColor: .systemBackground)
        #elseif canImport(AppKit)
        Color(nsColor: .windowBackgroundColor)
        #else
        Color.white
        #endif
    }

    /// Platform default secondary/card background (`secondarySystemBackground` on iOS).
    public static var defaultCardBackground: Color {
        #if canImport(UIKit)
        Color(uiColor: .secondarySystemBackground)
        #elseif canImport(AppKit)
        Color(nsColor: .underPageBackgroundColor)
        #else
        Color.gray.opacity(0.12)
        #endif
    }

    /// Returns a color from the asset catalog, or `fallback` if the named asset is missing.
    /// Lets an app build a theme from its own brand assets while staying portable.
    public static func named(_ name: String, fallback: Color) -> Color {
        #if canImport(UIKit)
        if let uiColor = UIColor(named: name) { return Color(uiColor) }
        #elseif canImport(AppKit)
        if let nsColor = NSColor(named: name) { return Color(nsColor) }
        #endif
        return fallback
    }
}

// MARK: - UI Metrics

/// Spacing, corner radius, animation, and shadow tokens.
public struct UIMetrics {
    public var defaultAnimationDuration: Double
    public var cardCornerRadius: CGFloat
    public var cardPadding: CGFloat
    public var largeCardCornerRadius: CGFloat
    public var listSpacing: CGFloat
    public var smallCornerRadius: CGFloat
    public var mediumCornerRadius: CGFloat
    public var largeCornerRadius: CGFloat
    public var buttonPadding: CGFloat
    public var smallPadding: CGFloat
    public var mediumPadding: CGFloat
    public var largePadding: CGFloat
    public var progressViewScale: CGFloat
    public var shadow: ShadowStyle

    public init(
        defaultAnimationDuration: Double = 0.3,
        cardCornerRadius: CGFloat = 12,
        cardPadding: CGFloat = 16,
        largeCardCornerRadius: CGFloat = 16,
        listSpacing: CGFloat = 8,
        smallCornerRadius: CGFloat = 8,
        mediumCornerRadius: CGFloat = 12,
        largeCornerRadius: CGFloat = 16,
        buttonPadding: CGFloat = 24,
        smallPadding: CGFloat = 8,
        mediumPadding: CGFloat = 16,
        largePadding: CGFloat = 24,
        progressViewScale: CGFloat = 1.2,
        shadow: ShadowStyle = ShadowStyle()
    ) {
        self.defaultAnimationDuration = defaultAnimationDuration
        self.cardCornerRadius = cardCornerRadius
        self.cardPadding = cardPadding
        self.largeCardCornerRadius = largeCardCornerRadius
        self.listSpacing = listSpacing
        self.smallCornerRadius = smallCornerRadius
        self.mediumCornerRadius = mediumCornerRadius
        self.largeCornerRadius = largeCornerRadius
        self.buttonPadding = buttonPadding
        self.smallPadding = smallPadding
        self.mediumPadding = mediumPadding
        self.largePadding = largePadding
        self.progressViewScale = progressViewScale
        self.shadow = shadow
    }

    public struct ShadowStyle {
        public var color: Color
        public var radius: CGFloat
        public var x: CGFloat
        public var y: CGFloat
        public var largeRadius: CGFloat
        public var largeX: CGFloat
        public var largeY: CGFloat

        public init(
            color: Color = Color.primary.opacity(0.1),
            radius: CGFloat = 4,
            x: CGFloat = 0,
            y: CGFloat = 2,
            largeRadius: CGFloat = 8,
            largeX: CGFloat = 0,
            largeY: CGFloat = 4
        ) {
            self.color = color
            self.radius = radius
            self.x = x
            self.y = y
            self.largeRadius = largeRadius
            self.largeX = largeX
            self.largeY = largeY
        }
    }
}
