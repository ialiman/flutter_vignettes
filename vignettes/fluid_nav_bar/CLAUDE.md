# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Build & Run Commands

```bash
# Install dependencies
flutter pub get

# Run on connected device/simulator
flutter run

# Run on web (Chrome)
flutter run -d chrome

# Run on specific iOS simulator
flutter run -d "iPhone 15"
```

## Architecture Overview

This is a Flutter vignette demonstrating a fluid-style animated navigation bar with custom Canvas drawing and Path-based animations.

### Component Hierarchy

```
main.dart (App entry)
└── demo.dart (FluidNavBarDemo)
    ├── FluidNavBar (fluid_nav_bar.dart)
    │   ├── _BackgroundCurvePainter - CustomPainter drawing the fluid curve background
    │   └── FluidNavBarButton (fluid_button.dart)
    │       └── FluidFillIcon (fluid_icon.dart)
    │           └── _FluidFillIconPainter - CustomPainter for animated icon fill
    └── Content pages (content/*.dart)
        ├── HomeContent
        ├── AccountContent
        └── GridContent
```

### Key Animation Patterns

**Dual Animation Controllers** (`fluid_nav_bar.dart:20-29`): The nav bar uses two independent `AnimationController`s - `_xController` for horizontal position and `_yController` for the vertical bounce of the fluid curve. They're merged via `Listenable.merge()` to trigger rebuilds.

**Custom Curves** (`curves.dart`): Three custom `Curve` implementations:
- `CenteredElasticOutCurve` / `CenteredElasticInCurve` - Modified elastic curves centered at 0.5 for symmetric bounce
- `LinearPointCurve` - Piecewise linear curve with configurable inflection point for timing control

**Path-Based Icon Animation** (`fluid_icon.dart:72-76`): Icons are drawn as paths and animated using `extractPartialPath()` from the shared library to create a "drawing/filling" effect.

**Bezier Curve Background** (`fluid_nav_bar.dart:154-216`): `_BackgroundCurvePainter` draws the fluid bump using cubic bezier curves with interpolated control points based on animation progress.

### Dependencies

- `shared`: Local package at `../_shared` providing utilities like `AppScrollBehavior`, `PlaceholderCard*` widgets, and `extractPartialPath()` for path manipulation
- `cupertino_icons`: iOS-style icons

### Icon Data System

Icons are defined as lists of `ui.Path` objects in `fluid_icon_data.dart`. The `FluidFillIcons` class provides static icon definitions (home, user, window, etc.) that can be progressively drawn.
