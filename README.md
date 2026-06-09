# DesignSystemKit

Configurable design tokens + reusable themed components, extracted from CheerCenter's
`AppConfiguration`. The generic parts (colors, UI metrics) became a kit; cheer-domain config
(difficulty/routine-status/scoring colors, stunt positions) stayed in the app.

Platforms: **iOS 17+**, **macOS 14+**. Standalone (no dependencies). `SteppedScoreInput` is iOS-only.

## Tokens

```swift
// Configure once at launch (defaults are sensible system values):
DesignSystem.colors = ColorTheme(
    primary: ColorTheme.named("BrandColor", fallback: .blue),  // asset-catalog with fallback
    accent: .purple
)
DesignSystem.metrics = UIMetrics(mediumCornerRadius: 14)

// Read anywhere:
someView.background(DesignSystem.colors.cardBackground)
        .cornerRadius(DesignSystem.metrics.mediumCornerRadius)
```

- **`ColorTheme`** — brand (primary/secondary/accent), semantic (success/warning/error/info/gold), backgrounds, text, borders. `ColorTheme.named(_:fallback:)` resolves an asset-catalog color with a fallback.
- **`UIMetrics`** — animation duration, corner radii (small/medium/large), paddings, `progressViewScale`, and a `ShadowStyle` (standard + large).

## Components

| Type | What it does |
|------|--------------|
| `ActionButtonView` | Full-width themed button (primary/secondary/destructive) with loading spinner + optional icon. |
| `ModalFormContainer` | Form sheet scaffold: title, cancel/confirm toolbar, inline error section, processing state, unsaved-changes swipe-dismiss guard. |
| `SteppedScoreInput` *(iOS)* | Decimal input with +/− steppers, optional slider/textfield, range clamping, haptics. |

## Not included (deliberately)

- **Button styles** (`PrimaryButtonStyle`, etc.) — already live in **SwiftIanKit**; re-adding here would collide for apps importing both.
- **Cheer-domain config** (`RoutineStatus`, `Performance`, `Difficulty`, `Scoring`, `Constants`) — app-specific, stays in CheerCenter.

## Verify

```bash
swift test                                                          # macOS (tokens + config)
xcodebuild -scheme DesignSystemKit -destination 'generic/platform=iOS' build
```

## Adopt in an app

1. Add `.package(path: "../DesignSystemKit")`, link `DesignSystemKit`.
2. Set `DesignSystem.colors`/`.metrics` at launch (map your asset-catalog colors via `ColorTheme.named`).
3. Replace `AppConfiguration.Colors.*` → `DesignSystem.colors.*` and `AppConfiguration.UI.*` → `DesignSystem.metrics.*`; delete the generic parts of `AppConfiguration`, keeping the cheer-domain structs.
4. `ActionButtonView.ButtonStyle` was renamed `ActionButtonView.Style`.

> Extracted by copy — CheerCenter still ships its own `AppConfiguration` until migrated. Components are compile-verified iOS+macOS; verify runtime appearance on device at adoption.
