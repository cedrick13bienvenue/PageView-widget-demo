# PageView Widget Demo

A Flutter demo project built to demonstrate how the `PageView` widget works — covering page navigation, controller setup, state management, and animated indicators.

## Widget Reference

Official Flutter documentation:
[PageView class — Flutter API](https://api.flutter.dev/flutter/widgets/PageView-class.html)

## What This Demo Shows

- `PageView.builder` for lazy, index-based page rendering
- `PageController` for programmatic navigation between pages
- `onPageChanged` callback to track the current page
- Animated dot indicator that updates as you navigate
- Prev / Next buttons that auto-disable at the first and last page

## Three Attributes Demonstrated

### 1. `scrollDirection` (default: `Axis.horizontal`)
Sets the scroll axis of the PageView. Change it to `Axis.vertical` and pages scroll up and down instead of left and right. Use this for vertical story feeds or top-to-bottom onboarding flows.

### 2. `pageSnapping` (default: `true`)
When `true`, the PageView snaps cleanly to each page when the user releases their finger. Set to `false` for free-scroll behaviour where a page can stop mid-way between two pages. Use `false` for carousel-style layouts that peek at adjacent pages.

### 3. `reverse` (default: `false`)
When `false`, pages progress left to right in the natural order. Set to `true` and the order reverses — the user swipes right to go forward. Use this for right-to-left language layouts such as Arabic or Hebrew.

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── screens/
│   └── page_view_screen.dart      # PageView logic and state
└── widgets/
    └── page_card.dart             # Reusable single page widget
```

## File Breakdown

### `main.dart`
Boots the app with `runApp()` and wraps everything in `MaterialApp`. Points `home` to `PageViewScreen`.

### `screens/page_view_screen.dart`
The only `StatefulWidget`. Owns the `PageController`, tracks `_currentPage`, and renders the `PageView.builder`, dot indicator, and navigation buttons.

### `widgets/page_card.dart`
A reusable `StatelessWidget` that draws one page — a colored background with a centered icon and title. Receives its data through constructor parameters.

## Key Concepts

| Concept | What it does |
|---|---|
| `PageView.builder` | Builds pages lazily — only renders a page when it appears on screen |
| `PageController` | Programmatic control over which page is shown |
| `onPageChanged` | Callback that fires every time the user lands on a new page |
| `setState()` | Tells Flutter to rebuild the UI when `_currentPage` changes |
| `animateToPage()` | Smoothly animates to a page with a given duration and curve |
| `dispose()` | Cleans up the `PageController` to prevent memory leaks |
| `onPressed: null` | Flutter's built-in way to disable and grey out a button |

## How to Run

**Requirements:** Flutter SDK installed

```bash
# Install dependencies
flutter pub get

# Run in Chrome
flutter run -d chrome
```

## The 5 Pages

| Page | Color | Icon |
|---|---|---|
| Welcome | Red | Waving hand |
| Explore | Blue | Compass |
| Create | Green | Brush |
| Launch | Orange | Rocket |
| Let's Go! | Purple | Star |

## Screenshots

All 5 pages of the demo running in Chrome:

<p>
  <img src="screenshots/Screenshot 2026-06-17 at 15.46.45.png" width="180" alt="Welcome page"/>
  <img src="screenshots/Screenshot 2026-06-17 at 15.46.50.png" width="180" alt="Explore page"/>
  <img src="screenshots/Screenshot 2026-06-17 at 15.46.55.png" width="180" alt="Create page"/>
  <img src="screenshots/Screenshot 2026-06-17 at 15.47.10.png" width="180" alt="Launch page"/>
  <img src="screenshots/Screenshot 2026-06-17 at 15.47.14.png" width="180" alt="Let's Go page"/>
</p>

## Resources

- [PageView class — Flutter API](https://api.flutter.dev/flutter/widgets/PageView-class.html)
- [Flutter documentation](https://docs.flutter.dev/)
- [Flutter cookbook](https://docs.flutter.dev/cookbook)
