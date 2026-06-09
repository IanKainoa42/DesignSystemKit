import SwiftUI

/// A full-width button with consistent theming, a built-in loading spinner, and optional icon.
///
/// Extracted from CheerCenter. Colors/metrics come from ``DesignSystem``.
public struct ActionButtonView: View {
    let title: String
    let action: () -> Void
    let style: Style
    let isLoading: Bool
    let isDisabled: Bool
    let iconName: String?

    public enum Style {
        case primary
        case secondary
        case destructive
    }

    public init(
        title: String,
        action: @escaping () -> Void,
        style: Style = .primary,
        isLoading: Bool = false,
        isDisabled: Bool = false,
        iconName: String? = nil
    ) {
        self.title = title
        self.action = action
        self.style = style
        self.isLoading = isLoading
        self.isDisabled = isDisabled
        self.iconName = iconName
    }

    public var body: some View {
        Button(action: action) {
            HStack {
                if isLoading {
                    ProgressView()
                        .scaleEffect(0.8)
                        .progressViewStyle(CircularProgressViewStyle(tint: textColor))
                } else if let iconName {
                    Image(systemName: iconName)
                        .accessibilityHidden(true) // decorative; title carries meaning
                }

                Text(isLoading ? "Loading..." : title)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(backgroundColor)
            .foregroundColor(textColor)
            .cornerRadius(DesignSystem.metrics.mediumCornerRadius)
        }
        .disabled(isDisabled || isLoading)
        .opacity(isDisabled ? 0.6 : 1.0)
        .accessibilityLabel(title)
        .accessibilityValue(isLoading ? "Loading" : "")
    }

    private var backgroundColor: Color {
        switch style {
        case .primary: return DesignSystem.colors.primary
        case .secondary: return DesignSystem.colors.tertiaryBackground
        case .destructive: return DesignSystem.colors.error
        }
    }

    private var textColor: Color {
        switch style {
        case .primary, .destructive: return .white
        case .secondary: return .primary
        }
    }
}
