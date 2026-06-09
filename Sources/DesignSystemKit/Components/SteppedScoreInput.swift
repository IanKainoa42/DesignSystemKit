#if canImport(UIKit)
import SwiftUI
import UIKit

/// A decimal value input with increment/decrement buttons, an optional slider, an optional
/// text field, range clamping, and haptic feedback on each step.
///
/// Extracted from CheerCenter. Default tint comes from ``DesignSystem``. iOS-only (decimal
/// keyboard + haptics).
public struct SteppedScoreInput: View {
    @Binding var value: Double

    var range: ClosedRange<Double>
    var step: Double
    var precision: Int
    var showSlider: Bool
    var showTextField: Bool
    var color: Color
    var label: String // for accessibility

    @FocusState private var isFocused: Bool

    public init(
        value: Binding<Double>,
        range: ClosedRange<Double> = 0...10,
        step: Double = 0.1,
        precision: Int = 1,
        showSlider: Bool = false,
        showTextField: Bool = true,
        color: Color = DesignSystem.colors.primary,
        label: String
    ) {
        self._value = value
        self.range = range
        self.step = step
        self.precision = precision
        self.showSlider = showSlider
        self.showTextField = showTextField
        self.color = color
        self.label = label
    }

    public var body: some View {
        HStack(spacing: 12) {
            StepperButton(systemName: "minus", color: color, accessibilityLabel: "Decrease \(label)") {
                decrement()
            }
            .disabled(value <= range.lowerBound)
            .opacity(value <= range.lowerBound ? 0.5 : 1.0)

            if showSlider {
                Slider(value: $value, in: range, step: step)
                    .tint(color)
                    .accessibilityLabel(label)
            }

            if showTextField {
                TextField("0.0", value: $value, format: .number)
                    .keyboardType(.decimalPad)
                    .multilineTextAlignment(.center)
                    .frame(width: 60)
                    .textFieldStyle(.roundedBorder)
                    .focused($isFocused)
                    .onChange(of: isFocused) { _, focused in
                        if !focused { validateInput() }
                    }
                    .accessibilityLabel("\(label) value")
            }

            StepperButton(systemName: "plus", color: color, accessibilityLabel: "Increase \(label)") {
                increment()
            }
            .disabled(value >= range.upperBound)
            .opacity(value >= range.upperBound ? 0.5 : 1.0)
        }
    }

    private func increment() {
        guard value < range.upperBound else { return }
        value = rounded(value + step)
        triggerHapticFeedback()
    }

    private func decrement() {
        guard value > range.lowerBound else { return }
        value = rounded(value - step)
        triggerHapticFeedback()
    }

    private func validateInput() {
        if value < range.lowerBound {
            value = range.lowerBound
        } else if value > range.upperBound {
            value = range.upperBound
        }
        value = rounded(value)
    }

    private func rounded(_ val: Double) -> Double {
        let multiplier = pow(10.0, Double(precision))
        return (val * multiplier).rounded() / multiplier
    }

    private func triggerHapticFeedback() {
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
    }
}

private struct StepperButton: View {
    let systemName: String
    let color: Color
    let accessibilityLabel: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.body)
                .fontWeight(.bold)
                .frame(width: 32, height: 32)
                .background(color.opacity(0.15))
                .foregroundColor(color)
                .clipShape(Circle())
                .accessibilityHidden(true)
                .frame(minWidth: 44, minHeight: 44) // accessibility touch target
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(accessibilityLabel ?? systemName)
    }
}
#endif
